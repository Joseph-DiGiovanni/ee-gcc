/* The clobbered HI, LO and accumulator pseudos of a multiplication may
   go to general registers (-dl: `pref LO01_REG, else LO01_AND_GR_REGS'):
   two products made together both use the first pipeline's `mult'.  */
void f(unsigned char *base, int stride, int rowB, int rowA)
{
  int *b = (int *) (rowB * stride);
  int *a = (int *) (rowA * stride);
  for (int left = ((((stride ^ 3) + 5) ^ 7) + 9) ^ 11; left > 0; left -= 4)
    {
      int wordA = *a;
      int wordB = *b;
      *b = wordA;
      *a = wordB;
      a++;
      b++;
    }
}
