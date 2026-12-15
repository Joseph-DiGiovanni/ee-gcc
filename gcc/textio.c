/* Text-mode file I/O and messages as on a Win32 host.
   Copyright (C) 2026 Free Software Foundation, Inc.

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

/* A Win32 C library opens files in text mode: a line feed written
   becomes a carriage return and a line feed, a carriage return and
   line feed read become a line feed (a lone carriage return stays),
   and a control-Z read ends the file.  On Win32 the C library does this
   itself.  On a POSIX host configured with --enable-win32-compat
   (WIN32_COMPAT), these routines provide such streams with the GNU C
   library's fopencookie; otherwise they open files as usual.  */

#define _GNU_SOURCE 1
#include "config.h"
#include "system.h"
#include "textio.h"

#if defined (WIN32_COMPAT) && ! defined (_WIN32)
#define EMULATE_TEXT_MODE
#endif

/* Convert LEN bytes at BUF in place as a text-mode read does; return the
   new length.  */

int
text_convert_input (buf, len)
     char *buf;
     int len;
{
#ifdef EMULATE_TEXT_MODE
  char *in, *out, *end;

  for (in = out = buf, end = buf + len; in < end; in++)
    {
      if (*in == 0x1a)
	break;
      if (*in == '\r' && in + 1 < end && in[1] == '\n')
	continue;
      *out++ = *in;
    }
  return out - buf;
#else
  return len;
#endif
}

#ifdef EMULATE_TEXT_MODE

struct text_in
{
  char *buf;
  size_t len, pos;
};

static ssize_t
text_in_read (cookie, buf, size)
     void *cookie;
     char *buf;
     size_t size;
{
  struct text_in *t = (struct text_in *) cookie;

  if (size > t->len - t->pos)
    size = t->len - t->pos;
  memcpy (buf, t->buf + t->pos, size);
  t->pos += size;
  return size;
}

static int
text_in_close (cookie)
     void *cookie;
{
  struct text_in *t = (struct text_in *) cookie;

  free (t->buf);
  free (t);
  return 0;
}

/* The raw stream under a text-mode output stream.  */

struct text_out
{
  FILE *f;
};

/* That of stdout, which text_reopen_stdout redirects.  */

static struct text_out *stdout_text_out;

static ssize_t
text_out_write (cookie, buf, size)
     void *cookie;
     const char *buf;
     size_t size;
{
  FILE *f = ((struct text_out *) cookie)->f;
  size_t i, start;

  for (i = start = 0; i < size; i++)
    if (buf[i] == '\n')
      {
	if (fwrite (buf + start, 1, i - start, f) != i - start
	    || fwrite ("\r\n", 1, 2, f) != 2)
	  return -1;
	start = i + 1;
      }
  if (fwrite (buf + start, 1, size - start, f) != size - start)
    return -1;
  return size;
}

/* Seek in the raw stream: positions are those of the file, as ftell
   gives them for a text-mode stream on Win32.  */

static int
text_out_seek (cookie, offset, whence)
     void *cookie;
     off64_t *offset;
     int whence;
{
  FILE *f = ((struct text_out *) cookie)->f;

  if (fseek (f, (long) *offset, whence) != 0)
    return -1;
  *offset = ftell (f);
  return 0;
}

static int
text_out_close (cookie)
     void *cookie;
{
  struct text_out *t = (struct text_out *) cookie;
  int r = fclose (t->f);

  if (t == stdout_text_out)
    stdout_text_out = 0;
  free (t);
  return r;
}

/* Wrap the raw output stream F so that each line feed written to the
   result is written to F as a carriage return and a line feed.  */

static FILE *
text_wrap_output (f, mode, tp)
     FILE *f;
     const char *mode;
     struct text_out **tp;
{
  cookie_io_functions_t io;
  struct text_out *t = (struct text_out *) xmalloc (sizeof *t);

  t->f = f;
  if (tp)
    *tp = t;
  memset (&io, 0, sizeof io);
  io.write = text_out_write;
  io.seek = text_out_seek;
  io.close = text_out_close;
  return fopencookie (t, mode, io);
}
#endif /* EMULATE_TEXT_MODE */

/* Open NAME as fopen does, in text mode unless MODE has a `b'.  */

FILE *
text_fopen (name, mode)
     const char *name;
     const char *mode;
{
#ifndef EMULATE_TEXT_MODE
  return fopen (name, mode);
#else
  FILE *f;

  if (strchr (mode, 'b'))
    return fopen (name, mode);

  if (mode[0] == 'r' && !strchr (mode, '+'))
    {
      cookie_io_functions_t io;
      struct text_in *t;
      size_t alloc = 8192;

      f = fopen (name, "rb");
      if (f == 0)
	return 0;
      t = (struct text_in *) xmalloc (sizeof *t);
      t->buf = xmalloc (alloc);
      t->len = t->pos = 0;
      for (;;)
	{
	  size_t n = fread (t->buf + t->len, 1, alloc - t->len, f);
	  t->len += n;
	  if (t->len < alloc)
	    break;
	  alloc *= 2;
	  t->buf = xrealloc (t->buf, alloc);
	}
      fclose (f);
      t->len = text_convert_input (t->buf, t->len);
      memset (&io, 0, sizeof io);
      io.read = text_in_read;
      io.close = text_in_close;
      return fopencookie (t, "r", io);
    }

  f = fopen (name, mode);
  if (f == 0)
    return 0;
  f = text_wrap_output (f, mode, (struct text_out **) 0);
  /* Unbuffered (the raw stream is buffered), so that ftell, which adds
     the bytes waiting in the buffer as they are, not as they will be
     written, gives the position in the file.  */
  if (f)
    setvbuf (f, (char *) 0, _IONBF, 0);
  return f;
#endif
}

/* Make stdout and stderr text-mode streams.  */

void
text_stdio ()
{
#ifdef EMULATE_TEXT_MODE
  FILE *out = fdopen (dup (fileno (stdout)), "w");
  FILE *err = fdopen (dup (fileno (stderr)), "w");

  setvbuf (err, NULL, _IONBF, 0);
  stdout = text_wrap_output (out, "w", &stdout_text_out);
  stderr = text_wrap_output (err, "w", (struct text_out **) 0);
  setvbuf (stderr, NULL, _IONBF, 0);
#endif
}

/* Format VALUE into BUF as `%.PRECg' does, on Win32 and with
   WIN32_COMPAT as in the Microsoft C library: at most 17 significant
   digits, an exponent of at least three digits
   (`1.0000000000000001e-005') and no sign on a negative zero.  The
   digits are those of VALUE rounded to 17 significant digits, then
   rounded half up to PREC digits.  BUF has room for 40 characters.  */

void
text_format_g (buf, prec, value)
     char *buf;
     int prec;
     double value;
{
#if defined (_WIN32) || defined (WIN32_COMPAT)
  char tmp[40];
  char digits[18];
  char *p = buf;
  int exp, i, n;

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
  if (prec > 17)
    prec = 17;
  else if (prec < 1)
    prec = 1;

  /* TMP is `[-]D.DDDDDDDDDDDDDDDDe[+-]XX'.  */
  sprintf (tmp, "%.16e", value);
  i = 0;
  if (tmp[0] == '-')
    *p++ = '-', i = 1;
  digits[0] = tmp[i];
  memcpy (digits + 1, tmp + i + 2, 16);
  digits[17] = 0;
  exp = atoi (tmp + i + 19);

  if (prec < 17 && digits[prec] >= '5')
    {
      for (n = prec - 1; n >= 0 && digits[n] == '9'; n--)
	digits[n] = '0';
      if (n >= 0)
	digits[n]++;
      else
	{
	  digits[0] = '1';
	  exp++;
	}
    }
  digits[prec] = 0;
  for (n = prec; n > 1 && digits[n - 1] == '0'; n--)
    digits[n - 1] = 0;

  if (exp < -4 || exp >= prec)
    {
      *p++ = digits[0];
      if (n > 1)
	{
	  *p++ = '.';
	  memcpy (p, digits + 1, n - 1);
	  p += n - 1;
	}
      sprintf (p, "e%c%03d", exp < 0 ? '-' : '+', exp < 0 ? -exp : exp);
    }
  else if (exp < 0)
    {
      *p++ = '0';
      *p++ = '.';
      for (i = exp; i < -1; i++)
	*p++ = '0';
      strcpy (p, digits);
    }
  else
    {
      for (i = 0; i <= exp; i++)
	*p++ = i < n ? digits[i] : '0';
      if (n > exp + 1)
	{
	  *p++ = '.';
	  strcpy (p, digits + exp + 1);
	}
      else
	*p = 0;
    }
#else
  sprintf (buf, "%.*g", prec, value);
#endif
}

/* The name messages give the program called NAME: on Win32 and with
   WIN32_COMPAT, NAME.exe.  */

char *
text_progname (name)
     const char *name;
{
#if defined (_WIN32) || defined (WIN32_COMPAT)
  size_t len = strlen (name);
  char *p;

  if (len >= 4 && !strcmp (name + len - 4, ".exe"))
    return (char *) name;
  p = xmalloc (len + 5);
  memcpy (p, name, len);
  strcpy (p + len, ".exe");
  return p;
#else
  return (char *) name;
#endif
}

/* Reopen stdout as the text-mode file NAME; return zero on failure.  */

int
text_reopen_stdout (name)
     const char *name;
{
#ifndef EMULATE_TEXT_MODE
  return freopen (name, "w", stdout) != 0;
#else
  /* Keep the stream, which may have been saved (as cccp's deps_stream
     for -M), and write what follows to NAME.  */
  FILE *f = fopen (name, "w");

  if (f == 0)
    return 0;
  fflush (stdout);
  fclose (stdout_text_out->f);
  stdout_text_out->f = f;
  return 1;
#endif
}
