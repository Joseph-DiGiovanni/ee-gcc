/* FLAGS: -O2 -G0 -mcpu=r5400 -mdouble-float -ffast-math -dS */
/* -mcpu=r5400 schedules for the VR5400: two pipelines that take
   integer and floating-point operations alike, a floating-point
   operation keeping one for all but the last cycle of its latency.  */
extern float sqrtf (float);

int l1 (int *a, int *b, int *c) { return *a + *b + *c; }
int m1 (int a, int b, int c) { return a * b + b * c + c * a; }
int d1 (int a, int b) { return a / b + b; }
float a1 (float a, float b, float c) { return (a + b) + (b + c) + (c + a); }
float x1 (float a, float b, float c) { return (a * b) + (b * c) + (c * a); }
double x2 (double a, double b, double c) { return (a * b) + (b * c); }
float q1 (float a, float b, float c) { return a / b + b / c + c / a; }
float s1 (float a, float b) { return sqrtf (a) + b; }
float n1 (float a, float b) { return -a * b + __builtin_fabsf (b); }
float c1 (int a, int b) { return (float) a * (float) b; }
int c2 (float a, float b) { return a < b; }

void
st (int *p, float a, float b)
{
  float c = a / b;
  p[0] = 1; p[1] = 2; p[2] = 3; p[3] = 4; p[4] = 5; p[5] = 6;
  p[6] = (int) c;
}
