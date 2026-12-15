/* After reload, an insn deleted between the function's notes and its
   first block leaves no dependence on the first block's insns in the
   sched2 dump.
   ARGS: -quiet -O2 -G0 -dR
   DUMPS: sched2  */
int g (int);
int f (int *p) { __asm__ volatile ("" ::: "memory"); return *p; }
int h (int a) { return g (a) + 1; }
