/* Wide structs and complex values pass by reference, TImode in a register.  */
struct I4 { int a, b, c, d; };
struct I2 { int a, b; };
struct V { float x, y, z, w; } __attribute__((aligned(16)));
typedef int ti __attribute__((mode(TI)));
extern void e1(int, struct I4, int);
extern void e2(int, struct I2, int);
extern void e3(int, struct V, int);
extern void e4(int, __complex__ double, int);
extern void e5(int, ti, int);
extern void e6(int, __complex__ long, int);
void c1(struct I4 *p) { e1(1, *p, 2); }
void c2(struct I2 *p) { e2(1, *p, 2); }
void c3(struct V *p) { e3(1, *p, 2); }
void c4(__complex__ double *p) { e4(1, *p, 2); }
void c5(ti *p) { e5(1, *p, 2); }
void c6(__complex__ long *p) { e6(1, *p, 2); }
int g1(int a, struct I4 s, int b) { return a + s.c + b; }
int g3(int a, struct V s, int b) { return a + (int)s.z + b; }
