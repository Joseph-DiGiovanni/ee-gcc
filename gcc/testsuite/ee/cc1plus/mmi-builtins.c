/* The types of the multimedia and unaligned word builtins.
   ARGS: -quiet -O2 -G0  */
int a = __builtin_paddw;
int b = __builtin_pabsw;
int c = __builtin_pmfhi;
int d = __builtin_mfhi;
int e = __builtin_madd;
int f = __builtin_getunaligned;
int g = __builtin_setunaligned;
typedef int TI __attribute__ ((mode (TI)));
TI h (TI x) { return __builtin_paddw (x, x, x); }
struct V { TI v; V (TI x) : v (__builtin_paddw (x, x)) {} TI get () const { return __builtin_pcpyld (v, v); } };
TI k (TI x) { V q (x); return q.get (); }
