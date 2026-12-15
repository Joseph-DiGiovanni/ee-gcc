/* FLAGS: -O1 -G0 -g -flive-range -flive-range-scope -fno-live-range-gdb */
/* A scope block for each live range that splits a user variable.  */
extern int g (int);
int w[16];

int
walk (int n, int k)
{
  int i, s = 0;

  for (i = 0; i < n; i++)
    s += w[i & 15] * k + g (i);
  return s;
}
