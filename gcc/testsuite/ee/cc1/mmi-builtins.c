/* The R5900 multimedia builtins: 128-bit operands in general registers,
   the result in a new register, HI and LO moves.  ARGS: -quiet -O2 -G0 -dp  */
typedef int TI __attribute__ ((mode (TI)));
typedef int DI __attribute__ ((mode (DI)));
extern TI gt[4];
TI f1 (TI a, TI b) { return __builtin_paddw (a, b); }
TI f2 (TI *p, TI x) { TI r = __builtin_pcpyld (p[0], x); return __builtin_psubb (r, 7); }
TI f3 (TI a) { return __builtin_pexcw (__builtin_pabsh (a)); }
TI f4 (void) { return __builtin_pextlw (__builtin_pmfhi (), __builtin_pmflo ()); }
TI f5 (void) { return __builtin_pmfhl_lw (); }
TI f6 (TI a) { __builtin_pmthi (a); __builtin_pmtlo (a); return __builtin_pmaddw (a, gt[1]); }
DI f7 (DI *p) { p[0] = __builtin_mfhi (); return __builtin_mfhi () + 1; }
void f8 (TI *p, int n) { int j; for (j = 0; j < n; j++) p[j] = __builtin_qfsrv (p[j], p[j + 1]); }
TI f9 (int a, int b) { return __builtin_por (a, b); }
TI f10 (TI a) { return __builtin_pmthl_lw (a); }
