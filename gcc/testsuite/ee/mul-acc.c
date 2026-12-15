/* When combine makes a multiply-accumulate (*mul_acc_si_r5900), and
   the multiplication it splits out of one (mulsi3_internal).  */

/* Combined: the addend is a parameter or comes from another block.  */
int a1 (int a, int b, int c) { return a * b + c; }
int a2 (int a, int b, int c, int d)
{
  int t = c + d;
  if (d > 3)
    t = t * 7 + 2;
  return a * b + t;
}

/* Not combined: the addend is set in the same block by an insn the
   addition is linked to.  */
int b1 (int a, int b, int c, int d) { int t = c + d; return a * b + t; }
int b2 (int a, int b, int *c) { return a * b + *c; }

/* Combined: the addend's first use is the store.  */
int b4 (int a, int b, int c, int d, int *p)
{
  int t = c + d;
  *p = t;
  return a * b + t;
}

/* Three insns ending in the copy to v0: the inner product becomes
   `mult $5,$6', `mflo'.  */
int c1 (int a, int b, int c, int d) { return a + b * c * d; }

/* Combined: the result is the register the multiplication set.  */
int d1 (int a, int b, int c, int *p) { int v = a * b; v += c; *p = v; return 0; }
void d2 (int a, int b, int c, int *p) { int r = a * b; r = r + c; p[0] = r; p[1] = r; }
