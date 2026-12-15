/* Emulation of the text-mode file I/O of a Win32 host.
   Copyright (C) 1999 Free Software Foundation, Inc.

This file is part of GNU CC.

GNU CC is free software; you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation; either version 2, or (at your option)
any later version.

GNU CC is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with GNU CC; see the file COPYING.  If not, write to
the Free Software Foundation, 59 Temple Place - Suite 330,
Boston, MA 02111-1307, USA.  */

/* With --enable-win32-compat, the compiler reads and writes files the
   way a program built for Win32 does when it opens them in text mode:
   every LF written becomes CR LF, a CR LF read becomes LF, and a ^Z read
   ends the file.  system.h routes open, read, fopen and freopen here;
   the standard streams are replaced before main runs.  A program built
   for Win32 (MinGW) gets the text mode from its C library; it uses
   text_format_g, text_stat and the output buffers at the end.  */

#define TEXTMODE_C
#define _GNU_SOURCE
#include "config.h"
#include "system.h"

#ifdef HOST_TEXT_IO

#ifndef _WIN32

static void text_stderr_buffering PARAMS ((FILE *));

/* Per-descriptor state of files opened in text mode.  */
struct text_fd
{
  char text;		/* Nonzero if the descriptor is in text mode.  */
  char eof;		/* Nonzero once a ^Z has been read.  */
  int pending;		/* A byte read ahead after a CR, or -1.  */
};

#define MAX_TEXT_FD 256
static struct text_fd text_fds[MAX_TEXT_FD];

static void
set_text_fd (fd)
     int fd;
{
  if (fd >= 0 && fd < MAX_TEXT_FD)
    {
      text_fds[fd].text = 1;
      text_fds[fd].eof = 0;
      text_fds[fd].pending = -1;
    }
}

static int
is_text_fd (fd)
     int fd;
{
  return fd >= 0 && fd < MAX_TEXT_FD && text_fds[fd].text;
}

/* Open a file as a Win32 program does: in text mode.  */

int
text_open VPARAMS ((const char *name, int flags, ...))
{
#ifndef ANSI_PROTOTYPES
  const char *name;
  int flags;
#endif
  va_list ap;
  int mode, fd;

  VA_START (ap, flags);
#ifndef ANSI_PROTOTYPES
  name = va_arg (ap, const char *);
  flags = va_arg (ap, int);
#endif
  mode = (flags & O_CREAT) ? va_arg (ap, int) : 0;
  va_end (ap);

  fd = open (name, flags, mode);
  set_text_fd (fd);
  return fd;
}

/* Read from FD, turning CR LF into LF and stopping at ^Z if FD is in
   text mode.  */

long
text_read (fd, buf, count)
     int fd;
     void *buf;
     size_t count;
{
  struct text_fd *t;
  unsigned char *p = (unsigned char *) buf;
  ssize_t got, i, out;

  if (! is_text_fd (fd))
    return read (fd, buf, count);
  t = &text_fds[fd];
  if (t->eof || count == 0)
    return 0;

  if (t->pending >= 0)
    {
      p[0] = t->pending;
      t->pending = -1;
      got = 1;
      if (count > 1)
	{
	  ssize_t more = read (fd, p + 1, count - 1);
	  if (more < 0)
	    return more;
	  got += more;
	}
    }
  else
    {
      got = read (fd, p, count);
      if (got <= 0)
	return got;
    }

  for (i = 0, out = 0; i < got; i++)
    {
      unsigned char c = p[i];

      if (c == 0x1a)
	{
	  t->eof = 1;
	  break;
	}
      if (c == '\r')
	{
	  if (i + 1 < got)
	    {
	      if (p[i + 1] == '\n')
		continue;
	    }
	  else
	    {
	      unsigned char next;
	      if (read (fd, &next, 1) == 1)
		{
		  if (next == '\n')
		    c = '\n';
		  else
		    t->pending = next;
		}
	    }
	}
      p[out++] = c;
    }
  return out;
}

/* Streams in text mode, built with fopencookie.  */

static ssize_t
text_stream_read (cookie, buf, size)
     void *cookie;
     char *buf;
     size_t size;
{
  return text_read ((int) (long) cookie, buf, size);
}

static ssize_t
text_stream_write (cookie, buf, size)
     void *cookie;
     const char *buf;
     size_t size;
{
  int fd = (int) (long) cookie;
  char out[2 * 4096];
  size_t i = 0;

  while (i < size)
    {
      size_t n = 0;
      while (i < size && n < sizeof out - 1)
	{
	  if (buf[i] == '\n')
	    out[n++] = '\r';
	  out[n++] = buf[i++];
	}
      {
	size_t done = 0;
	while (done < n)
	  {
	    ssize_t w = write (fd, out + done, n - done);
	    if (w <= 0)
	      return -1;
	    done += w;
	  }
      }
    }
  return size;
}

static int
text_stream_close (cookie)
     void *cookie;
{
  int fd = (int) (long) cookie;
  if (fd < 0 || fd > 2)
    {
      if (fd < MAX_TEXT_FD)
	text_fds[fd].text = 0;
      return close (fd);
    }
  return 0;
}

static FILE *
text_fdopen (fd, mode)
     int fd;
     const char *mode;
{
  cookie_io_functions_t io;
  FILE *f;

  io.read = text_stream_read;
  io.write = text_stream_write;
  io.seek = NULL;
  io.close = text_stream_close;
  set_text_fd (fd);
  f = fopencookie ((void *) (long) fd, mode, io);
  /* A stream that is not a console holds 4096 characters, for
     compatibility with GNU 2.9-ee-991111b: what the programs write
     comes out in blocks of that size and at fflush, fclose and exit.
     (glibc takes the size only with a buffer.)  */
  if (f != NULL && ! isatty (fd))
    setvbuf (f, (char *) malloc (4096), _IOFBF, 4096);
  return f;
}

/* Open NAME with fopen MODE; in text mode unless MODE says `b'.  */

FILE *
text_fopen (name, mode)
     const char *name;
     const char *mode;
{
  int flags, fd;
  FILE *f;

  if (strchr (mode, 'b'))
    return fopen (name, mode);

  if (mode[0] == 'r')
    flags = strchr (mode, '+') ? O_RDWR : O_RDONLY;
  else if (mode[0] == 'w')
    flags = (strchr (mode, '+') ? O_RDWR : O_WRONLY) | O_CREAT | O_TRUNC;
  else
    flags = (strchr (mode, '+') ? O_RDWR : O_WRONLY) | O_CREAT | O_APPEND;

  fd = open (name, flags, 0666);
  if (fd < 0)
    return NULL;
  f = text_fdopen (fd, mode);
  if (f == NULL)
    close (fd);
  return f;
}

/* Reopen STREAM, one of the standard streams, on NAME.  */

FILE *
text_freopen (name, mode, stream)
     const char *name;
     const char *mode;
     FILE *stream;
{
  FILE *f;
  int fd;

  if (strchr (mode, 'b'))
    return freopen (name, mode, stream);

  f = text_fopen (name, mode);
  if (f == NULL)
    return NULL;
  fd = (stream == stdin ? 0 : stream == stdout ? 1 : stream == stderr ? 2 : -1);
  fclose (stream);
  if (fd == 0)
    stdin = f;
  else if (fd == 1)
    stdout = f;
  else if (fd == 2)
    stderr = f;
  return f;
}

/* Put the standard streams in text mode before main runs.  */

static void text_io_init PARAMS ((void)) __attribute__ ((constructor));

static void
text_io_init ()
{
  FILE *f;

  if ((f = text_fdopen (0, "r")) != NULL)
    stdin = f;
  if ((f = text_fdopen (1, "w")) != NULL)
    stdout = f;
  if ((f = text_fdopen (2, "w")) != NULL)
    {
      text_stderr_buffering (f);
      stderr = f;
    }
}

/* perror: `S: MESSAGE' and a CR LF written straight to the standard
   error, ahead of what stderr holds.  */

void
text_perror (s)
     const char *s;
{
  const char *msg = strerror (errno);
  size_t len = (s && *s ? strlen (s) + 2 : 0) + strlen (msg) + 2;
  char *buf = (char *) alloca (len + 1);

  if (s && *s)
    sprintf (buf, "%s: %s\r\n", s, msg);
  else
    sprintf (buf, "%s\r\n", msg);
  write (2, buf, strlen (buf));
}

/* stderr is buffered as the other text streams unless it is a console:
   what the programs write to it comes out when they exit, after what
   the programs they ran wrote.  */

static void
text_stderr_buffering (f)
     FILE *f;
{
  if (isatty (2))
    setvbuf (f, NULL, _IONBF, 0);
}

#endif /* ! _WIN32 */

/* stat with the rule of the Microsoft C library: a name that ends in a
   slash or backslash, other than a root directory, does not exist
   (ENOENT), so cpp drops the driver's `-I DIR\' (%I) from its include
   path.  */

int
text_stat (name, buf)
     const char *name;
     struct stat *buf;
{
  size_t len = strlen (name);

  if (len > 1 && (name[len - 1] == '/' || name[len - 1] == '\\')
      && ! (len == 3 && name[1] == ':'))
    {
      errno = ENOENT;
      return -1;
    }
  return stat (name, buf);
}

/* Format VALUE into BUF like `%.PRECg' of the Microsoft C library: at
   most 17 significant digits, an exponent of at least three digits
   (`1.0000000000000001e-005'), `1.#INF', `1.#QNAN' for infinities and
   NaNs, and `0' for a negative zero.  A precision under 17 rounds the
   17 digits, halves up (`0.1428571428571429' for 1/7 at 16).  BUF has
   room for 40 characters.  */

static void text_round_g PARAMS ((char *, int, double));

/* Format VALUE into BUF like text_format_g, for a precision PREC
   under 17.  */

static void
text_round_g (buf, prec, value)
     char *buf;
     int prec;
     double value;
{
  char digits[40];
  char *p, *q;
  int exp, n, i;

  sprintf (digits, "%.16e", value);
  p = digits;
  q = buf;
  if (*p == '-')
    *q++ = *p++;
  exp = atoi (strchr (p, 'e') + 1);

  /* The 17 digits, without the point.  */
  p[1] = p[0];
  p++;
  p[17] = 0;

  /* Round them to PREC digits, halves up.  */
  if (p[prec] >= '5')
    {
      for (i = prec - 1; i >= 0 && p[i] == '9'; i--)
	p[i] = '0';
      if (i >= 0)
	p[i]++;
      else
	{
	  memmove (p + 1, p, prec);
	  p[0] = '1';
	  exp++;
	}
    }
  p[prec] = 0;

  /* Drop the trailing zeros.  */
  for (n = prec; n > 1 && p[n - 1] == '0'; n--)
    p[n - 1] = 0;

  if (exp < -4 || exp >= prec)
    {
      *q++ = p[0];
      if (n > 1)
	{
	  *q++ = '.';
	  memcpy (q, p + 1, n - 1);
	  q += n - 1;
	}
      sprintf (q, "e%c%02d", exp < 0 ? '-' : '+', exp < 0 ? -exp : exp);
    }
  else if (exp < 0)
    {
      *q++ = '0';
      *q++ = '.';
      for (i = -1; i > exp; i--)
	*q++ = '0';
      memcpy (q, p, n);
      q[n] = 0;
    }
  else
    {
      for (i = 0; i <= exp; i++)
	*q++ = i < n ? p[i] : '0';
      if (n > exp + 1)
	{
	  *q++ = '.';
	  memcpy (q, p + exp + 1, n - exp - 1);
	  q += n - exp - 1;
	}
      *q = 0;
    }
}

void
text_format_g (buf, prec, value)
     char *buf;
     int prec;
     double value;
{
  char *e;

  if (value != value)
    {
      strcpy (buf, "1.#QNAN");
      return;
    }
  if (value - value != 0)
    {
      strcpy (buf, value < 0 ? "-1.#INF" : "1.#INF");
      return;
    }
  if (value == 0)
    value = 0;
  if (prec < 17 && value != 0)
    text_round_g (buf, prec, value);
  else
    sprintf (buf, "%.*g", prec > 17 ? 17 : prec, value);
  e = strchr (buf, 'e');

  /* With a precision over 17, an exponent from 17 up to the precision
     is still written in full, the digits after the 17th being zeros
     (`18446744073709552000').  */
  if (e != 0 && prec > 17 && atoi (e + 1) >= 17 && atoi (e + 1) < prec)
    {
      int units = atoi (e + 1);
      char *p, *q;
      int n = 0;

      for (p = q = buf; p < e; p++)
	if (*p != '.')
	  {
	    if (*p != '-')
	      n++;
	    *q++ = *p;
	  }
      for (; n <= units; n++)
	*q++ = '0';
      *q = 0;
      return;
    }

  if (e != 0 && strlen (e + 2) < 3)
    {
      int n = strlen (e + 2);

      memmove (e + 2 + 3 - n, e + 2, n + 1);
      memset (e + 2, '0', 3 - n);
    }
}

#ifdef _WIN32

/* The output buffers of a Win32 host (system.h): 4096 characters held
   unless the stream is a console, written out when the buffer fills, at
   fflush and fclose and at exit; perror writes ahead of them.  */

struct text_obuf
{
  FILE *f;
  int direct;		/* Nonzero for a console: not buffered.  */
  size_t len;
  char buf[4096];
};

int text_fputc PARAMS ((int, FILE *));

#define MAX_TEXT_OBUF 64
static struct text_obuf *text_obufs[MAX_TEXT_OBUF];
static int text_obufs_hooked;

static void
text_obuf_write (b)
     struct text_obuf *b;
{
  if (b->len)
    fwrite (b->buf, 1, b->len, b->f);
  b->len = 0;
  fflush (b->f);
}

static void
text_obuf_flush_all ()
{
  int i;

  for (i = 0; i < MAX_TEXT_OBUF; i++)
    if (text_obufs[i] != 0 && ! text_obufs[i]->direct)
      text_obuf_write (text_obufs[i]);
}

/* The buffer of F, or 0 if F is written through.  */

static struct text_obuf *
text_obuf (f)
     FILE *f;
{
  int i, free_slot = -1;
  struct text_obuf *b;

  if (f == NULL || f == stdin)
    return 0;
  for (i = 0; i < MAX_TEXT_OBUF; i++)
    if (text_obufs[i] != 0 && text_obufs[i]->f == f)
      return text_obufs[i]->direct ? 0 : text_obufs[i];
    else if (text_obufs[i] == 0 && free_slot < 0)
      free_slot = i;
  if (free_slot < 0)
    return 0;
  b = (struct text_obuf *) malloc (sizeof *b);
  if (b == 0)
    return 0;
  b->f = f;
  b->direct = isatty (fileno (f));
  b->len = 0;
  text_obufs[free_slot] = b;
  if (! text_obufs_hooked)
    {
      text_obufs_hooked = 1;
      atexit (text_obuf_flush_all);
    }
  return b->direct ? 0 : b;
}

static void
text_obuf_put (b, s, n)
     struct text_obuf *b;
     const char *s;
     size_t n;
{
  size_t i;

  for (i = 0; i < n; i++)
    {
      b->buf[b->len++] = s[i];
      if (b->len == sizeof b->buf)
	text_obuf_write (b);
    }
}

int
text_vfprintf (f, format, ap)
     FILE *f;
     const char *format;
     va_list ap;
{
  struct text_obuf *b = text_obuf (f);
  char small[1024];
  char *s = small;
  int n;
  va_list aq;

  if (b == 0)
    return vfprintf (f, format, ap);
  va_copy (aq, ap);
  n = vsnprintf (small, sizeof small, format, aq);
  va_end (aq);
  if (n < 0)
    return n;
  if (n >= (int) sizeof small)
    {
      s = (char *) malloc (n + 1);
      vsnprintf (s, n + 1, format, ap);
    }
  text_obuf_put (b, s, n);
  if (s != small)
    free (s);
  return n;
}

int
text_fprintf VPARAMS ((FILE *f, const char *format, ...))
{
#ifndef ANSI_PROTOTYPES
  FILE *f;
  const char *format;
#endif
  va_list ap;
  int n;

  VA_START (ap, format);
#ifndef ANSI_PROTOTYPES
  f = va_arg (ap, FILE *);
  format = va_arg (ap, const char *);
#endif
  n = text_vfprintf (f, format, ap);
  va_end (ap);
  return n;
}

int
text_printf VPARAMS ((const char *format, ...))
{
#ifndef ANSI_PROTOTYPES
  const char *format;
#endif
  va_list ap;
  int n;

  VA_START (ap, format);
#ifndef ANSI_PROTOTYPES
  format = va_arg (ap, const char *);
#endif
  n = text_vfprintf (stdout, format, ap);
  va_end (ap);
  return n;
}

int
text_fputs (s, f)
     const char *s;
     FILE *f;
{
  struct text_obuf *b = text_obuf (f);

  if (b == 0)
    return fputs (s, f);
  text_obuf_put (b, s, strlen (s));
  return 0;
}

int
text_puts (s)
     const char *s;
{
  text_fputs (s, stdout);
  return text_fputc ('\n', stdout);
}

int
text_fputc (c, f)
     int c;
     FILE *f;
{
  struct text_obuf *b = text_obuf (f);
  char ch = c;

  if (b == 0)
    return fputc (c, f);
  text_obuf_put (b, &ch, 1);
  return (unsigned char) c;
}

size_t
text_fwrite (p, size, n, f)
     const void *p;
     size_t size, n;
     FILE *f;
{
  struct text_obuf *b = text_obuf (f);

  if (b == 0)
    return fwrite (p, size, n, f);
  text_obuf_put (b, (const char *) p, size * n);
  return n;
}

int
text_fflush (f)
     FILE *f;
{
  struct text_obuf *b;

  if (f == NULL)
    {
      text_obuf_flush_all ();
      return fflush (NULL);
    }
  b = text_obuf (f);
  if (b == 0)
    return fflush (f);
  text_obuf_write (b);
  return ferror (f) ? EOF : 0;
}

int
text_fclose (f)
     FILE *f;
{
  int i;

  for (i = 0; i < MAX_TEXT_OBUF; i++)
    if (text_obufs[i] != 0 && text_obufs[i]->f == f)
      {
	if (! text_obufs[i]->direct)
	  text_obuf_write (text_obufs[i]);
	free (text_obufs[i]);
	text_obufs[i] = 0;
	break;
      }
  return fclose (f);
}

/* freopen, after what is held for the stream is written out (cpp
   --help, then the output file on stdout).  */

FILE *
text_freopen_flush (name, mode, f)
     const char *name;
     const char *mode;
     FILE *f;
{
  text_fflush (f);
  return freopen (name, mode, f);
}

/* perror writes straight to the standard error, ahead of the buffer.  */

void
text_perror (s)
     const char *s;
{
  if (s && *s)
    fprintf (stderr, "%s: %s\n", s, strerror (errno));
  else
    fprintf (stderr, "%s\n", strerror (errno));
  fflush (stderr);
}

#endif /* _WIN32 */

#endif /* HOST_TEXT_IO */
