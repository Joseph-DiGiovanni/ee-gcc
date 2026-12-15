/* FLAGS: -O2 -dp */
/* A function defined without declaration specifiers keeps the blocks
   the sibling call pass finds, which get new notes after the first jump
   pass; a user label between two blocks merged in place goes; dividing
   a doubleword by a constant makes no insns for a high-part multiply
   the R5900 does not have.  */
foo (p, a, b)
     unsigned short *p;
{
  return p[0] == 134;
}

int
g (int a)
{
  goto l;
  for (;;)
    a++;
 l:
  return a;
}

h (int a)
{
  goto l;
  for (;;)
    a++;
 l:
  return a;
}

unsigned long
udiv10 (unsigned long x)
{
  return x / 10;
}
