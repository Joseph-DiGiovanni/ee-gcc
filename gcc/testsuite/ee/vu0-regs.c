/* No VU0 registers: `vf1' is an unknown register name and "=j" an
   inconsistent constraint.  */
typedef int v4 __attribute__ ((mode (TI)));
void f (void) { asm volatile ("" ::: "vf1"); }
void g (v4 *p) { v4 x; asm ("lqc2 %0,0(%1)" : "=j" (x) : "r" (p)); *p = x; }
float k (float, float, int);
float t (float x) { return k (x, 0.0f, 1); }
