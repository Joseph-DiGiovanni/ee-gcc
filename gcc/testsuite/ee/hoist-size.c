/* FLAGS: -Os -G0 */
long long
f (long long acc, int c, int *p)
{
  if (c)
    {
      p[0] = acc >> 32;
      return acc;
    }
  return (acc >> 32) + p[1];
}

int
g (unsigned x, int c, int *p)
{
  switch (c)
    {
    case 0:
      return (x >> 5) + p[0];
    case 1:
      return (x >> 5) - p[1];
    default:
      return (x >> 5) ^ c;
    }
}
