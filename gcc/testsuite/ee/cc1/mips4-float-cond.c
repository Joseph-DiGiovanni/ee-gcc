/* With -mips4 a choice between integers on a floating-point condition
   is a branch; a choice on an integer condition still uses movz or
   movz.s, and a choice between floats on a floating-point condition
   movt.s.  ARGS: -quiet -O2 -G0 -mips4 */
int fcmp (float a, float b) { return a <= b; }
int icmp (int a, int b, int c) { return a ? b : c; }
float fsel (float a, float b, int c) { return c ? a : b; }
float fsel2 (float a, float b, float c, float d) { return c < d ? a : b; }
int isel2 (int a, int b, float c, float d) { return c < d ? a : b; }
