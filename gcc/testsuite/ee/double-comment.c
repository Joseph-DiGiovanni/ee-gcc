/* FLAGS: -O2 -G0 -mabi=n32 */
double big = 18446744073709551616.0;
double bigger = 1.0e19;
double huge = 1.0e21;

double
f (unsigned long long x)
{
  return (double) x + 18446744073709551616.0;
}
