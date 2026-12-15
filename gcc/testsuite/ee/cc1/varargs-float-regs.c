/* A varargs function saves the single-float argument registers its
   named arguments leave free below the general ones: all of them, also
   when an odd number of them is free.  */
int one (float a, ...)
{
  int *p = (int *) __builtin_next_arg (a);
  return p[0] + (int) a;
}

int two (float a, float b, ...)
{
  int *p = (int *) __builtin_next_arg (b);
  return p[0] + (int) (a + b);
}

int three (float a, float b, float c, ...)
{
  int *p = (int *) __builtin_next_arg (c);
  return p[0] + (int) (a + b + c);
}

int mixed (int n, float a, ...)
{
  int *p = (int *) __builtin_next_arg (a);
  return p[0] + n + (int) a;
}
