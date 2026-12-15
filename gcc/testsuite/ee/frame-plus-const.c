/* A constant added to the sum of a register and the frame pointer is
   added to the frame pointer first: with stack arguments the address
   of a local array is the frame pointer plus 16.  */
extern void h (int, int, int, int, int, int, int, int, int, char *);

void
f1 (int a, int b)
{
  char buf[100];
  h (1, 2, 3, 4, 5, 6, 7, 8, 9, buf + 4 + a * b);
}

void
f2 (int a, int b)
{
  char buf[100];
  h (1, 2, 3, 4, 5, 6, 7, 8, 9, buf + 4 + (a + b));
}

void
f3 (int a)
{
  char buf[100];
  h (1, 2, 3, 4, 5, 6, 7, 8, 9, buf - 4 + a);
}

void
f4 (int a)
{
  char buf[100];
  h (1, 2, 3, 4, 5, 6, 7, 8, 9, buf + 4 + a * 4);
}

void
f5 (int a)
{
  char buf[70000];
  h (1, 2, 3, 4, 5, 6, 7, 8, 9, buf + 40000 + a);
}

void
f6 (char *p, int a)
{
  int t = a + 4;
  char *q = p + 16;
  h (1, 2, 3, 4, 5, 6, 7, 8, 9, q + t);
}
