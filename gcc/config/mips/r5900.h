/* Definitions of target machine for GNU compiler.
   MIPS R5900 (the PlayStation 2's Emotion Engine), little endian ELF.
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

#include "mips/elfl64.h"

#undef CPP_PREDEFINES
#define CPP_PREDEFINES "-Dmips -DMIPSEL -DR5900 -D_mips -D_MIPSEL -D_R5900"

/* The extended profile header counts ten words, for compatibility
   with GNU 2.9-ee-991111b and 2.9-ee-991111-01.  */
#define PROFILE_EXTENDED_WORDS 10
