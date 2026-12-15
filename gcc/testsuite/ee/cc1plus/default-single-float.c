/* -fdefault-single-float: a floating constant without a suffix is a
   float; with an `l' suffix it is `both f and l'.
   ARGS: -quiet -O2 -G0 -fdefault-single-float  */
float h(float a) { return a * 1.5; }
double d = 0.1;
int s = sizeof (2.0);
double e = 2.0L;
