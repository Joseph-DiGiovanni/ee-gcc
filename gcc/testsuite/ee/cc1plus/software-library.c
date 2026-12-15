/* -Wsoftware-math-library: library calls for arithmetic and conversions
   (not comparisons), at most one warning per line.
   ARGS: -quiet -O2 -G0 -Wsoftware-math-library  */
double d, e;
float t1(float a) { return a * 2.0; }
double t2(float a) { return a; }
int t3(void) { return d < e; }
int t4(void) { return d + e > 0; }
long t5(long a, long b) { return a / b; }
unsigned t6(float a) { return (unsigned) a; }
void t7(void) { d = d * e; d = d + e; }
void t8(void) { d = d * e; }  void t9(void) { d = d * e; }
void t10(void) { d = d *
  e; }
