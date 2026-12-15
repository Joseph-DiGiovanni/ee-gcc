/* An old-style float parameter that arrives on the stack arrives as a
   double and is converted.  */
extern float gf;

void
f (a, b, c, d, e, g, h, i, x)
     int a, b, c, d, e, g, h, i;
     float x;
{
  gf = x;
}
