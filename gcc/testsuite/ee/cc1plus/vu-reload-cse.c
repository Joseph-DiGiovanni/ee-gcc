/* After reload, a general register loaded from a stack slot that a VU0
   register still holds (`a' was reloaded into vf3 for the asm) is
   loaded again with lq, not copied with qmfc2: the move from VU_REGS to
   GR_REGS costs less than memory (reload inherits it,
   vu-reload-inherit.c) but not 2, the cost reload_cse_simplify_set
   requires.
   ARGS: -quiet -O2 -G0 -fno-exceptions -mvu0-use-vf0-vf15  */
typedef int s128 __attribute__((mode(TI)));
void g(void);
void h(int, int, int, int, s128, s128);
void f(s128 *p, s128 *q)
{
  s128 a = *p, b = *q, o1, o2;
  g();
  asm volatile("" : : : "$16","$17","$18","$19","$20","$21","$22","$23","$30");
  asm("vmul %0, %2, %3\n\tvadd %1, %2, %3" : "=j"(o1), "=&j"(o2) : "j"(a), "j"(b));
  h(0, 0, 0, 0, a, o1);
}
