/* -fopt-stack at -O0: $fp and $31 with sd in 8-byte slots.
   ARGS: -quiet -O0 -fopt-stack  */
typedef int ti __attribute__((mode(TI)));
extern ti gt (ti);
extern int g (int);
ti f3 (ti a, ti b) { ti x = gt (a); gt (b); return x; }
int f4 (int a) { char buf[20]; buf[a] = 1; return g (buf[3]) + a; }
