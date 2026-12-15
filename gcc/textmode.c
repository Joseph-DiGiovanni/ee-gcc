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
   the standard streams are replaced before main runs.  */

#define TEXTMODE_C
#define _GNU_SOURCE
#include "config.h"
#include "system.h"

#ifdef HOST_TEXT_IO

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

#endif /* HOST_TEXT_IO */
