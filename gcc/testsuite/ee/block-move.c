/* Block moves that keep or add a jump (flow.c merge_blocks).  B has an
   incoming fallthru and jumps to C, whose only predecessor it is, and C
   falls through.  f8: C (the exit block, only a label) gets B's insns
   after its label, B keeps its jump.  g1, g3: C moves after B and ends
   with a new jump to the block it fell into.  */
int r (int);
void m (int *, int);
void abort (void);
int *s;
void f8 (int a, int b, int *v)
{
  if (a == 1) {
    if (b) s[2] = 1;
    m (v, 0);
    v[4] = v[0];
  } else {
    s[0] = r (1);
    m (v, 2);
  }
}
void g1 (int a, int b, int *v)
{
  if (a == 1) {
    m (v, 0);
    v[4] = v[0];
  } else {
    s[0] = r (1);
    abort ();
  }
  s[1] = r (2);
  if (b)
    s[2] = 7;
  s[3] = 9;
}
void g3 (int a, int b, int *v)
{
  if (b) goto L;
  if (a == 1) {
    m (v, 0);
    v[4] = v[0];
  } else {
    s[0] = r (1);
    abort ();
  }
  s[1] = r (2);
 L:
  s[3] = 9;
}
/* r1, r3, r6, r7: B is reached by jumps only (the block after the jump
   a first move adds).  C ending the insn chain (r1: a sibling call, r3:
   the jump closing the loop) gets B's insns after its label; C falling
   into another block moves after B with a new jump (r6); C ending in a
   jump moves after B and keeps its note (r7).  In r1 the rebuild after
   cse leaves the lone jump to the last block alone, and in r6 the
   rebuild after gcse's jump pass moves blocks too.  */
void exit (int);
void foo (int);
int h;
void r1 (int a)
{
  if (r (a) == 1)
    foo (1);
  else
    abort ();
  h = 3;
  if (r (h) == 3)
    foo (2);
  else
    abort ();
  exit (0);
}
void r3 (int a)
{
  for (;;)
    {
      if (r (a) == 1)
	foo (1);
      else
	abort ();
      h = 3;
      if (r (h) == 3)
	foo (2);
      else
	abort ();
      h = 4;
    }
}
void r6 (int a)
{
  if (r (a) == 1)
    foo (1);
  else
    abort ();
  h = 3;
  if (r (h) == 3)
    foo (2);
  else
    abort ();
  h = 4;
  if (a == 5)
    foo (5);
  foo (6);
}
void r7 (int a)
{
  if (r (a) == 1)
    foo (1);
  else
    abort ();
  h = 3;
  if (r (h) == 3)
    foo (2);
  else
    abort ();
  h = 4;
  while (r (h))
    h = 8;
  foo (6);
}
