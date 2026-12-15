/* FLAGS: -O2 -dp */
/* The epilogues of sibling calls are emitted in insn order; the second
   multiply pipeline is the third alternative of mulsi3_mult3_r5900.  */
extern void f (int);
extern void g (int);
extern int k (int);
void s3 (int x)
{
  int y = k (x);
  if (y > 3)
    g (y);
  else if (y < 0)
    f (y);
  else
    g (0);
}
int m1 (int a, int b, int c, int d) { return a * b + c * d; }
