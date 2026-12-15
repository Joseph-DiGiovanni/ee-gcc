/* Live range splitting.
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

/* Copy flags of a register in a range (RANGE_REG_COPY_FLAGS).  */
#define LIVE_RANGE_COPYIN	0x1	/* copy in at the start of the range */
#define LIVE_RANGE_COPYOUT	0x2	/* copy out at the end of the range */
#define LIVE_RANGE_CONST	0x4	/* register is a constant */

/* Nonzero if the live ranges are described to the debugger: only in
   stabs with the GNU extensions.  */
#define LIVE_RANGE_GDB_P \
  (flag_live_range_gdb && write_symbols == DBX_DEBUG \
   && use_gnu_debug_info_extensions)

/* Nonzero if each live range splitting a user variable becomes a scope
   block of its own: when the ranges are not described to the debugger
   but there is debugging information.  */
#define LIVE_RANGE_SCOPE_P \
  (flag_live_range_scope && ! LIVE_RANGE_GDB_P && write_symbols != NO_DEBUG)

extern void live_range		PROTO((rtx, FILE *));
extern void undo_live_range	PROTO((rtx));
