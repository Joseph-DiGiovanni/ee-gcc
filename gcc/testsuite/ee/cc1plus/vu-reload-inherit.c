/* A spilled 128-bit value reloaded into a VU0 register for one insn and
   needed in a general register by the next is copied with qmfc2 (the
   move from VU_REGS to GR_REGS is cheaper than a load); the other way
   from $2 it is loaded again with lqc2.
   ARGS: -quiet -O2 -G0 -fno-exceptions -mvu0-use-vf0-vf15  */
typedef int s128 __attribute__((mode(TI)));
void g(void);
void f1(s128 *p)
{
  s128 x, y;
  asm volatile("vsub.xyzw %0, vf0, vf0" : "=j"(x));
  g();
  asm volatile("vadd.xyzw %0, %1, %1" : "=j"(y) : "j"(x));
  p[0] = x;
  p[1] = y;
}
void f3(s128 *p)
{
  s128 x, y;
  asm volatile("vsub.xyzw %0, vf0, vf0" : "=j"(x));
  g();
  asm volatile("qmfc2 $0, %0" : : "j"(x));
  asm volatile("sq %0, 0($4)" : : "r"(x));
}
void f4(s128 *p)
{
  s128 x, y;
  asm volatile("vsub.xyzw %0, vf0, vf0" : "=j"(x));
  g();
  asm volatile("sq %0, 0($4)" : : "r"(x));
  asm volatile("qmfc2 $0, %0" : : "j"(x));
}
void f5(s128 *p)
{
  s128 x;
  asm volatile("vsub.xyzw %0, vf0, vf0" : "=j"(x));
  g();
  asm volatile("sq %0, 0($4)" : : "r"(x) : "$2", "$3", "$4", "$5", "$6", "$7");
  asm volatile("qmfc2 $0, %0" : : "j"(x));
}
void f6(s128 *p)
{
  s128 x;
  asm volatile("vsub.xyzw %0, vf0, vf0" : "=j"(x));
  g();
  asm volatile("qmfc2 $0, %0" : : "j"(x));
  asm volatile("sq %0, 0($4)" : : "r"(x) : "$2", "$3", "$4", "$5", "$6", "$7");
}
