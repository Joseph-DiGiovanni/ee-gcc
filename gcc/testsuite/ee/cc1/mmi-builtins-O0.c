/* The multimedia builtins without optimization: the arguments are
   expanded before the result register is made.  ARGS: -quiet -O0 -dp  */
typedef int TI __attribute__ ((mode (TI)));
TI g;
TI f1 (TI *p) { return __builtin_paddw (p[0], p[1]); }
TI f2 (TI a) { return __builtin_pminw (a, g); }
void f3 (TI a) { __builtin_pmthi (a); }
TI f4 (TI a) { TI x = __builtin_pmtlo (a); return x; }
