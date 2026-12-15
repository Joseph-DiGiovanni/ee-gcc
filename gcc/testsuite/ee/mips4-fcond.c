/* FLAGS: -O2 -G0 -mips4 */
/* Even with -mips4 a floating-point condition takes a branch for an
   integer result: there is no movt or movf.  A floating-point result
   still gets movt.s or movn.s.  */
int f1 (float a, float b) { return a == b; }
int f2 (int a, int b, int c, int d) { return a == b ? c : d; }
float f3 (int a, float b, float c) { return a ? b : c; }
float f4 (float a, float b, float c, float d) { return a < b ? c : d; }
int f5 (float a, float b, int c, int d) { return a < b ? c : d; }
long long f6 (float a, float b, long long c, long long d) { return a < b ? c : d; }
