/* FLAGS: -O2 -G0 -m5400 */
/* The VR5400's multiply-accumulate, multiply-negate, multiply-subtract
   and rotate instructions.  */
int
mac4 (int a, int b, int c, int d, int e, int f, int g, int h)
{
  return a * b + c * d + e * f + g * h;
}

int
msac (int a, int b, int c)
{
  return a - b * c;
}

int
mscloop (int *p, int *q, int n)
{
  int s = 0;

  while (n--)
    s -= *p++ * *q++;
  return s;
}

int
negloop (int *p, int *q, int n)
{
  int s = 0;

  while (n--)
    {
      s = -(*p++ * *q++);
      q[5] = s;
    }
  return s;
}

int
mulneg (int a, int b)
{
  return -(a * b);
}

int
neghigh (int a, int b)
{
  return (-((long long) a * b)) >> 32;
}

unsigned
uneghigh (unsigned a, unsigned b)
{
  return (-((unsigned long long) a * b)) >> 32;
}

long long
dmsac (long long acc, int a, int b)
{
  return acc - (long long) a * b;
}

unsigned long long
dumsac (unsigned long long acc, unsigned a, unsigned b)
{
  return acc - (unsigned long long) a * b;
}

long long
dmuls (int a, int b)
{
  return -((long long) a * b);
}

unsigned long long
dmulsu (unsigned a, unsigned b)
{
  return -((unsigned long long) a * b);
}

unsigned
rotr5 (unsigned x)
{
  return (x >> 5) | (x << 27);
}

unsigned
rotl5 (unsigned x)
{
  return (x << 5) | (x >> 27);
}

unsigned long long
drotr5 (unsigned long long x)
{
  return (x >> 5) | (x << 59);
}

unsigned long long
drotl40 (unsigned long long x)
{
  return (x << 40) | (x >> 24);
}
