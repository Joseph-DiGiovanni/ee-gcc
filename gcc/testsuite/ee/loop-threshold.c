/* Loop invariant motion moves `li 5' out of this 64-insn loop with a
   call: hi1, lo1 and accum1 count as non-fixed registers in loop.c's
   threshold (61 with them fixed).  */
extern void f (void);
#define S4(k) q[k] = i; q[k + 1] = i; q[k + 2] = i; q[k + 3] = i;
#define S16(k) S4 (k) S4 (k + 4) S4 (k + 8) S4 (k + 12)
void
g (volatile int *p, int *q, int n)
{
  int i;
  for (i = 0; i < n; i++)
    {
      f ();
      *p = 5;
      S16 (0) S16 (16) S16 (32) S4 (48) S4 (52)
      q[56] = i;
      q[57] = i;
    }
}
