/* FLAGS: -O2 -G0 -g -flive-range */
/* The LRn labels and `#k=' stabs of the live ranges, and a split
   variable's or parameter's register in each of its ranges.  */
extern int g (int);
static int hits;
int v[32];

int
scan (int *p, int n, int key)
{
  int i, found = -1;

  for (i = 0; i < n; i++)
    if (p[i] == key)
      {
	found = i;
	hits++;
      }
  for (i = 0; i < n; i++)
    v[i & 31] += g (found + i);
  return found;
}

int
count (int n)
{
  int i, c = 0;

  {
    int lim = n * 2;

    for (i = 0; i < lim; i++)
      c += g (i);
  }
  return c;
}
