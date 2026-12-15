/* __builtin_getunaligned and __builtin_setunaligned: lwl/lwr and usw.
   ARGS: -quiet -O2 -G0 -dp  */
char *f (void);
int g1 (void *p) { return __builtin_getunaligned (p); }
int g2 (char *p, int i) { return __builtin_getunaligned (p + i) + __builtin_getunaligned (p + i + 4); }
int g3 (void) { return __builtin_getunaligned ((void *) 0x100); }
int g4 (char **pp) { return __builtin_getunaligned (*pp); }
void s1 (void *p, int v) { __builtin_setunaligned (p, v); }
void s2 (char *p, int v) { __builtin_setunaligned (p + 3, v + 1); }
void s3 (int v) { __builtin_setunaligned (f (), v); }
void s4 (char **pp, long long v) { __builtin_setunaligned (*pp, v); }
