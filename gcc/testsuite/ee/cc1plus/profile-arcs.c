/* ARGS: -quiet -O2 -G0 -fprofile-arcs */
/* The arc counters of -fprofile-arcs follow the frame tables, in .data.  */
template <class T> T twice (T x) { return x > 0 ? x + x : -x; }
inline int sq (int x) { static int calls; calls++; return x * x; }
int use (int a)
{
  int (*f) (int) = sq;
  return twice (a) + f (a) + (int) twice (1.5f);
}
int loop (int n)
{
  int s = 0;
  while (n-- > 0)
    s += n & 1 ? n : 1;
  return s;
}
