/* FLAGS: -O2 -G0 -flive-range */
/* Live range splitting: copies in and out of the innermost loops,
   allocated first, and the pseudo and its copies given one register
   where they can.  */
extern int g (int);
extern double q (double);
int a[64];
double z[4];

int
sum (int *p, int n, int k)
{
  int i, s = 0;

  for (i = 0; i < n; i++)
    s += p[i] * k + g (i);
  return s + k;
}

void
fill (int n, int d)
{
  int m;

  for (m = 0; m < n; m++)
    z[m & 3] = m * 2 * d / 3.0 - d;
}

int
nest (int n, int c)
{
  int i, j, t = 0;

  for (i = 0; i < n; i++)
    {
      if (c)
	g (i);
      for (j = 0; j < n; j++)
	t += a[j] * i + g (j);
    }
  return t;
}

int
pressure (int *p, int n)
{
  int a0 = p[0], a1 = p[1], a2 = p[2], a3 = p[3], a4 = p[4], a5 = p[5];
  int a6 = p[6], a7 = p[7], a8 = p[8], a9 = p[9], b0 = p[10], b1 = p[11];
  int i;

  for (i = 0; i < n; i++)
    a[i] = g (a0 + a1 * i) + a2 + a3 * a4 + a5 + a6 * a7 + a8 + a9 * b0
	   + b1;
  return a0 + a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + b0 + b1;
}
