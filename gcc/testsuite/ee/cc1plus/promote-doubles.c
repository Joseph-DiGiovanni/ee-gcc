/* -Wpromote-doubles warns at each floating constant of type double
   (not float, not long double).
   ARGS: -quiet -O2 -G0 -Wpromote-doubles  */
double d, e;
float f;
void t1(void) { d = 2.0 + 3.0; }
void t2(void) { d = 2.0L; e = 1e3; f = 1.5f; }
static const double k = 4.0;
double t3(void) { return k; }
void t4(void) { f = 2.0; }
