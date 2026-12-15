/* FLAGS: -O3 -G0 -dp */
extern double t (double);
extern double y (int, double);

double
x (int a, int b)
{
  double v = 0.5;

  if ((long) (a - b) < 1)
    return -1.0;
  v = t (v);
  return y (1, v > 0.0 ? (int) v : (int) v - 1);
}

int
main ()
{
  return x (3, 1) > 0.0;
}
