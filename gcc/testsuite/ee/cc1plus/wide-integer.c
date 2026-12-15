/* Integer arithmetic wider than DImode is `unsupported wide integer
   operation'; conversions, constants and operations narrowed by fold
   are not.  */
unsigned long f(unsigned long x) { return x & ~(0xFULL << 32); }
long long k(long long a) { return a; }
unsigned long n(long long a, long long b) { return a + b; }
long long p(long a) { return a; }
long q(long long a) { return a; }
long long v = 5LL * 3;
long long w(void) { return 7LL * 3; }
long x(long long a) { return a & 0xFF; }
long long q2[2] = { 1LL << 100, -1LL };
int r(long long a) { return (int) a; }
long long u(long long a) { return (a); }
int v2(long long *p, long long *q) { return p - q; }
long long w2(long long a, int c) { return c ? a : 0; }
int h(long long a) { return a == 0; }
