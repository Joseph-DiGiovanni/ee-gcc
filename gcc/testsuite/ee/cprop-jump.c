/* FLAGS: -O2 -G0 -df */
/* cprop makes the second set of X a constant, and jump runs again after
   gcse: it makes a register for moving the set before the branch, which
   the register count of the flow dump includes.  */
double
normalize (double x)
{
  if (x == 0)
    x = 0;
  return x;
}
