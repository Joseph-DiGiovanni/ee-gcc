/* FLAGS: -O2 */
/* Load motion (gcse.c, -fedge-lm): with -G8 a small data variable is a
   MEM at a SYMBOL_REF; its stores do not kill its loads, so PRE takes
   the loads out of the loop and the stores update the reaching register
   (f, the store in f2's conditional block keeping the later load
   redundant).  A MEM at a symbol plus offset (h's s.y) is not handled.  */
int a, b, c;
void f (int n)
{
  int i;
  for (i = 0; i < n; i++)
    {
      a = a + 1;
      b = b + 2;
      if (n > 4)
	c = c * 3;
    }
}
int f2 (int n)
{
  int x = a;
  if (n)
    a = n;
  return x + a;
}
struct S { int x, y; } s;
int h (int n)
{
  int i;
  for (i = 0; i < n; i++)
    s.y = s.y + 3;
  return s.x;
}
