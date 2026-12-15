/* FLAGS: -O2 -G0 -mdouble-float -ffast-math */
/* With -mdouble-float the double-precision operations keep the default
   function units: a multiply takes 8 cycles, a division 36 and a square
   root 112.  */
extern double sqrt (double);

double
f1 (double a, double b, int *p)
{
  double c = a * b;
  p[0] = 1; p[1] = 2; p[2] = 3; p[3] = 4; p[4] = 5; p[5] = 6; p[6] = 7;
  return c + b;
}

double
f2 (double a, double b, int *p)
{
  double c = a / b;
  p[0] = 1; p[1] = 2; p[2] = 3; p[3] = 4; p[4] = 5; p[5] = 6; p[6] = 7;
  p[7] = 8; p[8] = 9;
  return c + b;
}

double
f3 (double a, double b, int *p)
{
  double c = sqrt (a);
  p[0] = 1; p[1] = 2; p[2] = 3; p[3] = 4; p[4] = 5; p[5] = 6; p[6] = 7;
  p[7] = 8; p[8] = 9; p[9] = 10; p[10] = 11; p[11] = 12;
  return c + b;
}

double
f4 (double a, double b, double c)
{
  return a * b + c;
}
