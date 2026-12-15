/* FLAGS: -O2 -G0 -g */
/* A variable-sized array is described as a pointer in the register
   that holds its address.  When that register got no hard register,
   the stab gives register 0.  */

void
unused (int n)
{
  char buf[n];
}

int
stored (int n)
{
  char buf[n];
  buf[0] = 1;
  return n;
}
