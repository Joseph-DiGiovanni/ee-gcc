/* -mcpu=r4100 has no floating-point unit: the save area of a varargs
   function has a doubleword for each floating-point argument register.
   ARGS: -quiet -O2 -G0 -mcpu=r4100 */
int f (int a, ...)
{
  __builtin_saveregs ();
  return a;
}

double g (double d)
{
  return d * 2.0;
}
