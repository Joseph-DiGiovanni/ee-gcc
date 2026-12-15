/* FLAGS: -O2 -G0 -ffast-math */
/* Two nops before div.s, sqrt.s and rsqrt.s, with -ffast-math.  */
float f (float a, float b) { return a / b; }
float g (float a, float b, float c) { return a / b + c; }
float r (float a, float b) { return a / __builtin_sqrtf (b); }
float r1 (float b) { return 1.0f / __builtin_sqrtf (b); }
float r2 (float b) { return 1.0f / b; }
