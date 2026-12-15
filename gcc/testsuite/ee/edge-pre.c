/* gcse's partial redundancy elimination is the edge based lazy code
   motion: an expression is inserted on an edge (splitting it when it is
   critical), and a load is killed only by the stores that may alias it
   (here a float store does not kill an int load, a store to b[2] does
   not kill b[1]) and by calls.  */
extern void use (int *);
int g, *p;
float fl;

int u (int n, int c)
{
  int s = 0;
  if (c)
    s = g;
  fl = 1.0f;
  s += g;
  return s;
}

int v (int n, int *q, float *r)
{
  int s = 0;
  if (n)
    s = *q;
  *r = 2.0f;
  s += *q;
  return s;
}

void s (int n)
{
  int i;
  for (i = 0; i < n; i++)
    *p = *p + i;
}

void t (int n, int *q)
{
  int i;
  for (i = 0; i < n; i++)
    g = g + q[i];
}

int bar (int n)
{
  int b[4];
  int s = 0, k;
  use (b);
  for (k = 0; k < n; k++)
    {
      s += b[1];
      b[2] = s;
    }
  return s + b[2];
}
