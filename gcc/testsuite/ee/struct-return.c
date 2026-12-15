/* Structs in BLKmode wider than a word are returned in memory; the
   block copy into the return slot keeps both halves of its split.  */
struct c2 { double re, im; };
struct c2 f1 (double a, double b) { struct c2 c; c.re = a; c.im = b; return c; }
struct i3 { int a[3]; };
struct i3 f2 (int x) { struct i3 s; s.a[0] = x; s.a[1] = 0; s.a[2] = x; return s; }
struct l2 { long a, b; };
struct l2 f3 (long x) { struct l2 s; s.a = x; s.b = 1; return s; }
struct i2 { int a, b; };
struct i2 f4 (int x) { struct i2 s; s.a = x; s.b = 1; return s; }
struct f4s { float a, b, c, d; };
struct f4s f5 (float x) { struct f4s s; s.a = s.b = s.c = s.d = x; return s; }
typedef int ti __attribute__((mode(TI)));
struct t1 { ti v; };
struct t1 f6 (ti x) { struct t1 s; s.v = x; return s; }
struct c1 { char a, b, c; };
struct c1 f7 (char x) { struct c1 s; s.a = s.b = s.c = x; return s; }
__complex__ double f8 (double a) { __complex__ double c; __real__ c = a; __imag__ c = a; return c; }
struct d1 { double d; };
struct d1 f9 (double x) { struct d1 s; s.d = x; return s; }
