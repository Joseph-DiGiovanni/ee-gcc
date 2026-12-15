/* FLAGS: -O2 -mcpu=r4000 */
/* Scheduling for the R4000 uses its costs, not the R5900's: a division
   by a constant multiplies in a doubleword (__muldi3).  Two insns issue
   per cycle for every CPU.  */
int
div7 (int x)
{
  return x / 7;
}

int
round8 (int x)
{
  return x / 8;
}

int
sel (int a, int b, int c)
{
  return c ? a : b;
}
