/* FLAGS: -O2 -G0 -dG */
int a[10];
int *q;

int
f (int i, int n)
{
  int s = 0;

  if (n)
    s = a[i] + *q;
  *q = 2;
  return s + a[i] + *q;
}

int
g (int i, int j)
{
  if (i > j)
    return a[i] * a[j];
  return a[i] * a[j] + i;
}
