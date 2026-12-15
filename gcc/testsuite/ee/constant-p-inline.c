/* FLAGS: -O2 -G0 -dr -ds */
static inline int
known (int x)
{
  return __builtin_constant_p (x);
}

/* The argument of an integrated KNOWN stays a register until cse.  */
int
f (void)
{
  return known (1);
}

int
g (int y)
{
  return __builtin_constant_p (y + 1);
}
