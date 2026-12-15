/* A sibling call stores its stack arguments into the incoming argument
   block, where the callee finds them once the frame is gone.  */
extern void h (int, int, int, int, int, int, int, int, int);
extern void h2 (int, int, int, int, int, int, int, int, int, int);

void
f1 (int a1, int a2, int a3, int a4, int a5, int a6, int a7, int a8, int a9)
{
  h (a1, a2, a3, a4, a5, a6, a7, a8, a9 + 1);
}

void
f2 (int a1, int a2, int a3, int a4, int a5, int a6, int a7, int a8, int a9,
    int a10)
{
  h2 (a1, a2, a3, a4, a5, a6, a7, a8, a10, a9);
}

void
f3 (int a, int b)
{
  h (a, b, 3, 4, 5, 6, 7, 8, a + b);
}
