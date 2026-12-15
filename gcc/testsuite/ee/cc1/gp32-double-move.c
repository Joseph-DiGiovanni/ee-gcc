/* With -mgp32 a double in general registers takes a pair of them:
   storing a constant zero first loads the pair, and reload asks for
   two registers for it.  ARGS: -quiet -O2 -G0 -mgp32 */
void clear (double *p, int n)
{
  while (n-- > 0)
    *p++ = 0;
}

void copy (double *d, double *s, int i)
{
  d[i] = s[i - 1];
}

double pick (double *p, int i)
{
  return p[i] = p[0];
}
