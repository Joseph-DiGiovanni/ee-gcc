/* -mdouble-float -msoft-float keeps the 64-bit floating-point registers
   of the default: the save area of a varargs function has a doubleword
   for each floating-point argument register.
   ARGS: -quiet -O2 -G0 -mdouble-float -msoft-float */
int f (int a, ...)
{
  __builtin_saveregs ();
  return a;
}

double g (double d)
{
  return d * 2.0;
}
