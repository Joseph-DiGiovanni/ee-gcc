/* ARGS: -quiet -O2 -G0 -msoft-float */
/* With -msoft-float the save area of a varargs function still has room
   for the floating-point argument registers, 4 bytes each.  */
int first (int n, ...)
{
  int *p = (int *) __builtin_next_arg (n);
  return p[0] + n;
}

long after_double (double d, ...)
{
  long *p = (long *) __builtin_next_arg (d);
  return p[1];
}

int seven (int a, int b, int c, int d, int e, int f, int g, ...)
{
  int *p = (int *) __builtin_next_arg (g);
  return p[0] + a + g;
}

int eight (int a, int b, int c, int d, int e, int f, int g, int h, ...)
{
  int *p = (int *) __builtin_next_arg (h);
  return p[0] + h;
}
