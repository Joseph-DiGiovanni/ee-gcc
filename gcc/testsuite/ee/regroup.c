/* With -fschedule-insns, fold regroups chains of +, *, &, |, ^ of one
   integer or pointer type of 4 to 8 operands into balanced trees, as
   it builds them; constants moved by the older association come
   first, chains through a conversion end there.  */
int a, b, c, d, e, f, g, h, i;
unsigned u, v, w;
unsigned char b0, b1, b2, b3;
int *p;
int l4 (void) { return a + b + c + d; }
int l5 (void) { return a + b + c + d + e; }
int l8 (void) { return a + b + c + d + e + f + g + h; }
int l9 (void) { return a + b + c + d + e + f + g + h + i; }
int r8 (void) { return a + (b + (c + (d + (e + (f + (g + h)))))); }
int m8 (void) { return ((a + b) + (c + (d + e))) + ((f + g) + h); }
int k1 (void) { return a + b + 7 + c + d; }
int k2 (void) { return a + 3 + b + 5 + c + d; }
int k3 (void) { return (a + 7) + (b + c) + d; }
int k4 (void) { return m8 () + (a + (b + (c + 3)) + 1); }
int t1 (void) { return a * b * c * d * e; }
int t2 (void) { return (a & b & c & d) | (a | b | c | e) | (a ^ b ^ c ^ d); }
int t3 (void) { return (int) (u + v + w) + (a + b); }
unsigned t4 (void) { return (unsigned) (a + b) + (unsigned) (c + d) + u; }
unsigned long long t5 (void)
{
  return b0 + ((unsigned long long) b1 << 8) + ((unsigned long long) b2 << 16)
	 + ((unsigned long long) b3 << 24);
}
int *t6 (void) { return p + a + b + c + d; }
int t7 (int x, int y, int z) { return p[x + 1 + y + z]; }
