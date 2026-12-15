/* FLAGS: -O2 -G0 -Wpromote-doubles -fdevstudio -malign-loops=4 -mmax-skip-loops=2 -malign-functions=4 -mmax-skip-jumps=3 */
/* The Cygnus options: `constant promoted to double' for each
   unsuffixed floating constant (-Wpromote-doubles), messages as
   `FILE(LINE) : ' (-fdevstudio) and the code alignments with their
   padding limits.  */
float a, b;
double d;
int g (int);
void f1 (void) { a = b * 2.0; }
void f2 (void) { a = b * 2.0f; d = 1.5L; }
int f3 (int n, int *p)
{
  int s = 0, i;
  for (i = 0; i < n; i++)
    {
      s += p[i] * 3;
      if (s > 100)
	s = g (s);
    }
  switch (n)
    {
    case 1: return g (3);
    case 2: return g (s);
    default: return __alignof__ (f1);
    }
}
