/* With -mgp32, a value wider than two words, a TImode integer too, is
   returned in memory.  ARGS: -quiet -O2 -G0 -mgp32 */
typedef int TI __attribute__ ((mode (TI)));
TI f (TI *p) { return *p; }
double k (double *p) { return *p; }
TI m (TI a, TI b) { return a; }
