/* Definitions of target machine for GNU compiler.
   The PlayStation 2's Emotion Engine (MIPS R5900), ELF.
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

/* For compatibility with SN Systems' GCC 2.95.3, cpp does not know
   #sccs: like any unknown directive it is passed through.  */
#undef SCCS_DIRECTIVE

/* What `-version' lists as enabled without options: -mlong64
   -msplit-addresses -mgas -mfp64 -mgp64 -msingle-float -m5900.  */
#undef TARGET_DEFAULT
#define TARGET_DEFAULT (MASK_FLOAT64 | MASK_64BIT | MASK_SINGLE_FLOAT	\
			| MASK_MIPS5900 | MASK_SPLIT_ADDR | MASK_GAS)

/* long is 64 bits, long long 128 (a TImode register), pointers 32.  */
#undef LONG_LONG_TYPE_SIZE
#define LONG_LONG_TYPE_SIZE 128
#undef MAX_LONG_TYPE_SIZE
#define MAX_LONG_TYPE_SIZE 128

/* Arithmetic on long long is an error unless -frelax-128.  */
#define MAX_INTEGER_COMPUTATION_MODE DImode

#undef Pmode
#define Pmode SImode
#undef POINTER_SIZE
#define POINTER_SIZE 32
#undef POINTER_BOUNDARY
#define POINTER_BOUNDARY 32

/* 128-bit values are aligned on 16 bytes, and so is the stack.  */
#undef BIGGEST_ALIGNMENT
#define BIGGEST_ALIGNMENT 128
#undef STACK_BOUNDARY
#define STACK_BOUNDARY 128
#undef MIPS_STACK_ALIGN
#define MIPS_STACK_ALIGN(LOC) (((LOC) + 15) & ~15)

/* Arguments on the stack take doubleword slots also with -mgp32.  */
#undef PARM_BOUNDARY
#define PARM_BOUNDARY 64

/* The R5900 issues two instructions a cycle.  */
#define ISSUE_RATE 2

/* For compatibility with SN Systems' GCC 2.95.3, find_reloads marks
   no reload as needing a register outside every reload group: a
   single reload may take a register of a group it conflicts with.  */
#define RELOAD_SINGLES_SHARE_GROUP_REGS

/* Functions start on 8 bytes (`.align 3').  */
#undef FUNCTION_BOUNDARY
#define FUNCTION_BOUNDARY 64

/* `cpp -v' prints its version and nothing after it.  */
#undef TARGET_VERSION
#define TARGET_VERSION

/* The include defaults of SN Systems' GCC 2.95.3: four directories
   with empty names, which are skipped, then /usr/include, a C system
   directory.  */
#define INCLUDE_DEFAULTS				\
  {							\
    { "", "G++", 1, 1, 0 },				\
    { "", 0, 0, 1, 0 },					\
    { "", "BINUTILS", 0, 0, 0 },			\
    { "", "GCC", 0, 0, 0 },				\
    { "/usr/include", 0, 0, 0, 0 },			\
    { 0, 0, 0, 0, 0 }					\
  }

/* For compatibility with SN Systems' GCC 2.95.3, a HOST_WIDE_INT
   printed in decimal in the assembler output and the dumps shows its
   low 32 bits, signed; in hexadecimal it shows whole.  */
#undef HOST_WIDE_INT_DEC_VALUE
#define HOST_WIDE_INT_DEC_VALUE(X) ((HOST_WIDE_INT) (int) (X))

/* Uninitialized statics go to .bss (.sbss within -G), as the size
   (unless -finhibit-size-directive), a label, then the alignment and
   the space, between .section and .previous.  */
#define ASM_OUTPUT_ALIGNED_LOCAL(STREAM, NAME, SIZE, ALIGN)		\
  do {									\
    fprintf (STREAM, "\t.section\t%s\n",				\
	     ((SIZE) > 0 && (SIZE) <= mips_section_threshold		\
	      ? ".sbss" : ".bss"));					\
    if (!flag_inhibit_size_directive)					\
      {									\
	fprintf (STREAM, "\t%s\t ", SIZE_ASM_OP);			\
	assemble_name (STREAM, NAME);					\
	fprintf (STREAM, ",%d\n", (SIZE));				\
      }									\
    mips_declare_object (STREAM, NAME, "", ":\n", 0);			\
    ASM_OUTPUT_ALIGN (STREAM, floor_log2 ((ALIGN) / BITS_PER_UNIT));	\
    ASM_OUTPUT_SKIP (STREAM, (SIZE));					\
    fputs ("\t.previous\n", STREAM);					\
  } while (0)

/* Uninitialized global data that is not common (all of it in C++, which
   then defers variables initialized at run time to the end of the file
   like these) goes to .bss (.sbss within -G) between .section and
   .previous: the alignment, then the object's type, size and label.  */
#define ASM_OUTPUT_ALIGNED_BSS(STREAM, DECL, NAME, SIZE, ALIGN)		\
  do {									\
    ASM_GLOBALIZE_LABEL (STREAM, NAME);					\
    fprintf (STREAM, "\t.section\t%s\n",				\
	     ((SIZE) > 0 && (SIZE) <= mips_section_threshold		\
	      ? ".sbss" : ".bss"));					\
    ASM_OUTPUT_ALIGN (STREAM, floor_log2 ((ALIGN) / BITS_PER_UNIT));	\
    last_assemble_variable_decl = (DECL);				\
    ASM_DECLARE_OBJECT_NAME (STREAM, NAME, DECL);			\
    ASM_OUTPUT_SKIP (STREAM, (SIZE) ? (SIZE) : 1);			\
    fputs ("\t.previous\n", STREAM);					\
  } while (0)

/* Common symbols give their alignment in bytes.  */
#define ASM_OUTPUT_ALIGNED_COMMON(STREAM, NAME, SIZE, ALIGN)		\
  do {									\
    mips_declare_object (STREAM, NAME, "\n\t.comm\t", ",%u,", (SIZE));	\
    fprintf (STREAM, "%u\n", (ALIGN) / BITS_PER_UNIT);			\
  } while (0)

/* Loops start on 8 bytes, labels after a barrier on 4.  */
#define LOOP_ALIGN(LABEL) 3
#define LABEL_ALIGN_AFTER_BARRIER(LABEL) 2
#define ASM_OUTPUT_MAX_SKIP_ALIGN(STREAM, LOG, MAX_SKIP)		\
  fprintf (STREAM, "\t.p2align %d\n", (LOG))

/* Global constructors and destructors are public functions that the
   linker finds by name (collect2's way): no .ctors or .dtors sections.  */
#undef ASM_OUTPUT_CONSTRUCTOR
#undef ASM_OUTPUT_DESTRUCTOR

/* main calls __main, not elf64.h's __gccmain.  */
#undef NAME__MAIN
#undef SYMBOL__MAIN

/* Values in BLKmode wider than a word are returned in memory; a 128-bit
   integer and the complex modes come back in registers.  */
#undef RETURN_IN_MEMORY
#define RETURN_IN_MEMORY(TYPE)						\
  ((TYPE_MODE (TYPE) == BLKmode						\
    && (unsigned HOST_WIDE_INT) int_size_in_bytes (TYPE) > UNITS_PER_WORD) \
   || (unsigned HOST_WIDE_INT) int_size_in_bytes (TYPE) > 2 * UNITS_PER_WORD)

/* A 128-bit integer is one .octa of its low 64 bits in hex; the
   assembler extends it with zeros.  */
#define ASM_OUTPUT_QUADRUPLE_INT(STREAM,VALUE)				\
  do {									\
    fprintf (STREAM, "\t.octa\t");					\
    if (GET_CODE (VALUE) == CONST_INT)					\
      print_operand (STREAM, VALUE, 'X');				\
    else								\
      output_addr_const (STREAM, VALUE);				\
    fprintf (STREAM, "\n");						\
  } while (0)

/* Template instances, inline functions and vtables go in one-only
   (link-once) sections, but not with stabs or COFF debugging
   information above -g1 unless -fforce-link-once: then they are weak
   symbols in the ordinary sections (.text, .rdata).  */
#define SUPPORTS_ONE_ONLY						\
  (debug_info_level <= DINFO_LEVEL_TERSE					\
   || (write_symbols != DBX_DEBUG && write_symbols != SDB_DEBUG)	\
   || flag_force_link_once)

/* `#pragma weak NAME [= VALUE]' (not `#pragma pack').  */
#define HANDLE_PRAGMA_WEAK 1

/* The R5900 multimedia builtins (__builtin_paddw and the rest; see
   mips_builtins in mips.c).  The front end declares them with its
   BUILTIN_FUNCTION, ENDLINK ending its argument lists.  */
extern int mips_builtin_count;
extern const char *mips_builtin_name ();
extern union tree_node *mips_builtin_type ();
extern struct rtx_def *mips_expand_builtin ();

#define MD_INIT_BUILTINS(ENDLINK)					\
  do {									\
    int i_;								\
    for (i_ = 0; i_ < mips_builtin_count; i_++)				\
      builtin_function (mips_builtin_name (i_),				\
			mips_builtin_type (i_, (ENDLINK)),		\
			(enum built_in_function) (END_BUILTINS + i_),	\
			NULL_PTR);					\
  } while (0)

#define MD_EXPAND_BUILTIN(EXP, TARGET, SUBTARGET, MODE, IGNORE)	\
  mips_expand_builtin (EXP, TARGET, SUBTARGET, MODE, IGNORE)
