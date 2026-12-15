/* Doubles live in general registers and move with one instruction on a
   64-bit target (movdf_internal2a), so they fill delay slots.  */
double d(double *p) { return *p; }
void s(double *p, double x) { *p = x; }
double c(void) { return 1.5; }
double g;
double l(void) { return g; }
void k(double x) { g = x; }
double m(double a, double b, int f) { return f ? a : b; }
