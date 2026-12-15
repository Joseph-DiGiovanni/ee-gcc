/* FLAGS: -O2 -G0 -dj -ds */
extern void g (int);
extern int h (int);

/* P is dereferenced before the test, which goes with the jump pass; the
   loop it guarded and the code only its other branch reached go too.  */
int
f (int *p, int a)
{
  int x = *p;

  while (a--)
    {
      if (p)
	for (;;)
	  g (a);
      x += h (a);
    }
  return x;
}

/* The test goes after cse, which loads through P instead of Q.  */
int
k (int *p, int a)
{
  int *q = p;
  int x = *q;

  if (p)
    for (;;)
      g (a);
  if (a)
    x = h (x);
  return x;
}
