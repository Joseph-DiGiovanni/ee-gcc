extern int g(int);
extern float gf(float);
int many(int a, int b, int c, int d)
{
  int x = g(a), y = g(b), z = g(c), w = g(d);
  int u = g(x + y), v = g(z + w);
  return x + y + z + w + u + v + a + b + c + d;
}
float fmany(float a, float b, float c)
{
  float x = gf(a), y = gf(b), z = gf(c);
  return x * y + z * a + b * c;
}
int locals(int n)
{
  int buf[20];
  int i;
  for (i = 0; i < 20; i++)
    buf[i] = g(i);
  return buf[n];
}
int dyn(int n)
{
  char *p = __builtin_alloca (n);
  p[0] = 1;
  return g((int) p);
}
int va(int n, ...)
{
  int *ap = (int *) __builtin_next_arg (n);
  return g(ap[0]);
}
