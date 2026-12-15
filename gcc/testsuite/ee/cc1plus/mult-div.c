/* R5900 multiplies and divides: mult with three operands, madd into LO,
   the widening and high-part multiplies, div with a separate trap,
   constants by shifts only when that takes two instructions.  */
int m1(int a, int b) { return a * b; }
int m2(int a, int b, int c) { return a * b + c; }
int m4(int *p, int n) { int s = 0, i; for (i = 0; i < n; i++) s += p[i] * p[i+1]; return s; }
unsigned long m6(unsigned a, unsigned b) { return (unsigned long)a * b; }
long m7(int a, int b) { return (long)a * b; }
int m8(int a, int b) { return ((long)a * b) >> 32; }
unsigned m9(unsigned a, unsigned b) { return ((unsigned long)a * b) >> 32; }
long m11(long a, long b) { return a * b; }
int c3(int a) { return a * 3; }
int c6(int a) { return a * 6; }
int c28(int a, int b) { return (a - b) * 28; }
long l100(long a) { return a * 100; }
long l12345(long a) { return a * 0x12345; }
int d1(int a, int b) { return a / b; }
int d2(int a, int b) { return a % b; }
unsigned d3(unsigned a, unsigned b) { return a / b; }
int d4(int a, int b, int *r) { *r = a % b; return a / b; }
int d7(int a) { return a / 7; }
unsigned u5(unsigned a) { return a / 5; }
int r7(int a) { return a % 7; }
long ld1(long a, long b) { return a / b; }
long ld7(long a) { return a / 7; }
