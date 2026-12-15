/* FLAGS: -O2 -G0 -dg -dd */
/* A function whose only call is a sibling call is a leaf function for
   reload (the return address pointer is marked used), and the call in
   a delay slot sequence keeps its sibling call flag.  */
void g (int);

void
f (void)
{
  g (1);
}
