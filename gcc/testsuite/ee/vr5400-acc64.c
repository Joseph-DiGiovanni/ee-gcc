/* FLAGS: -O1 -G0 -m5400 */
/* The VR5400's multiply-accumulate into a 64-bit sum.  */
long long
dmacloop (int *p, int *q, int n)
{
  long long s = 0;

  while (n--)
    s += (long long) *p++ * *q++;
  return s;
}

unsigned long long
dumacloop (unsigned *p, unsigned *q, int n)
{
  unsigned long long s = 0;

  while (n--)
    s += (unsigned long long) *p++ * *q++;
  return s;
}

int
sum8 (int *p, int *q)
{
  int s = p[0] * q[0];

  s += p[1] * q[1];
  s += p[2] * q[2];
  s += p[3] * q[3];
  return s;
}
