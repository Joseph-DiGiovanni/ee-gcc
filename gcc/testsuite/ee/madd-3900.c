/* FLAGS: -O2 -G0 -m3900 */
/* The R3900's multiply-accumulate on the R5900, and its three-operand
   multiply, which the R5900 does not use.  */
int
mac4 (int a, int b, int c, int d, int e, int f, int g, int h)
{
  return a * b + c * d + e * f + g * h;
}

int
dot8 (int *p, int *q)
{
  return (p[0] * q[0] + p[1] * q[1] + p[2] * q[2] + p[3] * q[3]
	  + p[4] * q[4] + p[5] * q[5] + p[6] * q[6] + p[7] * q[7]);
}

int
dot2loop (int *p, int *q, int n)
{
  int s = 0;

  while (n--)
    {
      s += p[0] * q[0];
      s += p[1] * q[1];
      p += 2;
      q += 2;
    }
  return s;
}

int
msub (int a, int b)
{
  return a - a * b;
}
