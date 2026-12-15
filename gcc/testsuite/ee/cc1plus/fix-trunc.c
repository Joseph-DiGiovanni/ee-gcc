/* float to int: cvt.w.s, no trunc.w.s on the R5900.  */
int c1(float a) { return (int) a; }
void c2(float a, int *p) { *p = (int) a; }
float c3(float a) { return (float) (int) a; }
unsigned c4(float a) { return (unsigned) a; }
void c5(float a, int *p) { p[7] = (int) a; }
