/* -fno-inline-debugging: no line stabs for the bodies of inlined
   functions (the RTL keeps their line notes: -da dumps unchanged).
   ARGS: -quiet -O2 -G0 -g -fno-inline-debugging  */
struct A {
  int v;
  int get () const
  {
    int r = v;
    if (r > 3)
      r += 7;
    return r * v;
  }
};
extern void use (int);
static inline int sq (int x)
{
  use (x);
  return x * x;
}
int f (A *a, int n)
{
  int s = 0;
  for (int i = 0; i < n; i++)
    s += a[i].get ();
  use (s);
  return sq (s) + a->get ();
}
