/* The padding of an inner short loop is trimmed by the delay slot
   scheduler, and the outer loop's branch keeps the inner loop's label
   as its target.  */
extern int h;

void
f (int a, int b, int c)
{
  do
    {
      while (b)
	;
    }
  while (c);
  h = a;
}
