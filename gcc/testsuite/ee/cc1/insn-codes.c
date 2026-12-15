/* The insn codes of the patterns in the RTL dumps:
   movti_internal 238, divsf3 97, abssi2 132, branch_fp_ne 358,
   blockage 471, return 474, call_value_internal1 492.
   ARGS: -quiet -O2 -G0 -dJ
   DUMPS: jump2  */
typedef int TI __attribute__ ((mode (TI)));
TI t (TI a) { return a; }
float f (float a, float b) { return a / b; }
int g (int a) { return a < 0 ? -a : a; }
int h (float a, float b) { return a == b; }
long k (long a, long b) { return a * b; }
