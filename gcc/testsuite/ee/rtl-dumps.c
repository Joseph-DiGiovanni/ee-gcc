/* FLAGS: -O2 -G0 -m5400 -dr -dc -dw -dK -dz */
/* Insn codes in the RTL dumps, the register dispositions in .flow2, the
   empty .range dump and the .peephole2 dump.  */
int
msac (int *p, int *q, int n)
{
  int s = 0;

  while (n--)
    s -= *p++ * *q++;
  return s;
}

unsigned
rotl5 (unsigned x)
{
  return (x << 5) | (x >> 27);
}

long long
shift (long long x, int n)
{
  return x >> n;
}
