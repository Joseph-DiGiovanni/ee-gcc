/* -fopt-stack: $31 clobbered by an asm is saved whole, with sq and lq,
   in a 16-byte slot like the other registers the asm clobbers.
   ARGS: -quiet -O2 -G0 -fopt-stack  */
extern int g (int);
int a (int x) { asm volatile ("" ::: "$31"); return x; }
int b (int x) { asm volatile ("" ::: "$16", "$17", "$31"); return x; }
int k (int x) { asm volatile ("" ::: "$31"); return g (x); }
