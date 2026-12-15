/* Loop invariant motion moves a set whose register lives one insn when
   threshold = (call in loop ? 1 : 2) * (1 + non-fixed hard registers)
   reaches the loop's insn count: hi1, lo1 and the second accumulator
   count as non-fixed (this loop has 64 insns; with them fixed the
   threshold is 61 and `li 5' stays in the loop).  */
extern void f(void);
#define S4(k) q[k] = i; q[k + 1] = i; q[k + 2] = i; q[k + 3] = i;
#define S16(k) S4(k) S4(k + 4) S4(k + 8) S4(k + 12)
void g(volatile int *p, int *q, int n)
{
  int i;
  for (i = 0; i < n; i++)
    {
      f();
      *p = 5;
      S16(0) S16(16) S16(32) S4(48) S4(52)
      q[56] = i;
      q[57] = i;
    }
}
