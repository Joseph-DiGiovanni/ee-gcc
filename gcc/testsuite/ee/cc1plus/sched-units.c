/* R5900 function units: loads, two ALUs, two multiply/divide units,
   the FPU (fmac, fdiv, flop) and VU0 transfers, two insns a cycle.  */
typedef int ti __attribute__((mode(TI)));
int all(int *p, int a, int b, float *f, ti *v, ti *w)
{
  ti x, y;
  float r;
  int i;
  asm volatile ("vadd.xyzw %0,%1,%1" : "=j"(x) : "j"(*v));
  y = x;
  asm volatile ("vsub.xyzw %0,%1,%1" : "=j"(x) : "j"(y));
  *w = x;
  *v = y;
  r = f[0] / f[1] + f[2] * f[3];
  i = p[0] * a + p[1] / b;
  return i + (int) r + a * b;
}
int r1(int *p, int a, int b, int c, int d) { return p[0] + (a + b) + (c - d); }
int r2(int a, int b, int c, int d, int e, int f) { return a * b + c * d + e * f; }
int r3(int a, int b, int c, int d) { return a / b + c / d; }
int r4(int a, int b, int c, int d) { return a / b + c * d; }
float f1(float *a) { return (a[0]+a[1])*(a[2]+a[3]) + (a[4]-a[5])*(a[6]-a[7]); }
float f2(float a, float b, float c, float d) { return a/b + c/d; }
extern void SetListLinkOffset(struct ObjectList *, int);
extern struct ObjectList g_list;
void g(void) { SetListLinkOffset(&g_list, 128); }
/* ARGS: -quiet -O2 -G0 -mvu0-use-vf0-vf31 */
