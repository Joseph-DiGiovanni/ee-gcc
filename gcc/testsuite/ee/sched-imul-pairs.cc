/* Before reload the R5900 issues two multiply/divide insns together:
   when one of the two best ready insns runs in a multiply/divide unit
   and another one is ready, both go first.  */
typedef unsigned char u8;

/* Two multiply-accumulates go before the copy of `stride'.  */
void swap_rows(u8 *base, int stride, int rowB, int rowA)
{
  int *b = (int *) (base + rowB * stride);
  int *a = (int *) (base + rowA * stride);
  for (int left = stride; left > 0; left -= 4)
    {
      int wordA = *a;
      int wordB = *b;
      *b = wordA;
      *a = wordB;
      a++;
      b++;
    }
}

/* Even against `left + n', which frees two registers.  */
void swap_rows_n(u8 *base, int stride, int rowB, int rowA, int n)
{
  int *b = (int *) (base + rowB * stride);
  int *a = (int *) (base + rowA * stride);
  for (int left = stride + n; left > 0; left -= 4)
    {
      int wordA = *a;
      int wordB = *b;
      *b = wordA;
      *a = wordB;
      a++;
      b++;
    }
}

/* A division pairs with a multiplication.  */
void div_mul(u8 *base, int stride, int rowB, int rowA)
{
  int *b = (int *) (rowB * stride);
  int *a = (int *) (rowA / stride);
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
