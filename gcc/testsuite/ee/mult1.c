/* hi1, lo1 and accum1 take integer modes: local-alloc puts the second
   multiplication's clobbers there (`mult1'), the second accumulator
   of a loop lives in lo1 (`mtlo1 $0', `madd1', `mflo1'), and a second
   widening product goes through hi1 and lo1 (`mfhi1', `mflo1').  */
int b3 (int a, int b, int c, int d) { return a * b + c * d; }
int g2 (int *p, int n)
{
  int i, s = 0, t = 0;
  for (i = 0; i < n; i++)
    {
      s += p[i] * p[i + 1];
      t += p[i] * p[i + 2];
    }
  return s + t;
}
long long h1 (int a, int b, int c, int d)
{
  return (long long) a * b + (long long) c * d;
}
int h2 (int a, int b, int c, int d) { return a / b + c / d; }
int h3 (int a, int b, int c, int d) { return a % b + c % d; }
