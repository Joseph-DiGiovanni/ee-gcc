/* ARGS: -quiet -O2 -G0 -g -fopt-stabs */
/* The type stabs stay commented out when an error ends the
   compilation.  */
double d;
short s;
long long a, b;
double use (void) { return d + s; }
long long mul (void) { return a * b; }
