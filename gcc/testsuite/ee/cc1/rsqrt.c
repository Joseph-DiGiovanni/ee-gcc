/* With -ffast-math the R5900 divides by a square root with one
   rsqrt.s of three registers; a plain division stays div.s.
   ARGS: -quiet -O2 -G0 -ffast-math */
extern float sqrtf (float);
float a (float x, float y) { return y / sqrtf (x); }
float b (float x) { return 1.0f / sqrtf (x); }
float c (float x, float y) { return x / y; }
float d (float x) { return sqrtf (x); }
