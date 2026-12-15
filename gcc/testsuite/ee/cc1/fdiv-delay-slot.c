/* div.s, sqrt.s and rsqrt.s never fill a delay slot; rsqrt.s divides
   any register by a square root (-ffast-math).
   ARGS: -quiet -O2 -G0 -ffast-math */
extern void g (float);
extern void gi (int);
void a (float x, float y) { g (x / y); }
void b (float x, float y) { g (x * y); }
void c (float x, float y) { g (x + y); }
void d (float x) { g (__builtin_sqrtf (x)); }
void e (float x) { g (-x); }
void f (float x) { g (__builtin_fabsf (x)); }
void h (float x) { gi ((int) x); }
void i (int x) { g ((float) x); }
float j (float x, float y) { return x / y; }
float k (float x, float y) { return 1.0f / __builtin_sqrtf (x); }
float k2 (float x, float y) { return y / __builtin_sqrtf (x); }
float k3 (float x, float y) { return 2.0f / __builtin_sqrtf (x); }
void n (float x, float y, float z) { g (x * y + z); }
