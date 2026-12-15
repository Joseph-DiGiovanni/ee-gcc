/* FLAGS: -O2 -G0 -fno-edge-lcm -dG */
extern void abort (void);
extern int q (int);

/* Two jumps to the block of `l', which nothing falls into: the first
   one gets a block of its own.  */
int
f (int a, int b)
{
  if (a)
    goto l;
  b = q (b);
  if (b)
    goto l;
  return 4;
 l:
  return q (a);
}

/* The edges into the loop and out of it are critical and fall through.  */
int
h (int a, int b)
{
  while (a--)
    b += 3;
  return b;
}

/* The store to *r does not kill the load from *q.  */
int
g (int n, int *q, float *r)
{
  int s = 0;

  if (n)
    s = *q;
  *r = 2.0f;
  s += *q;
  return s;
}
