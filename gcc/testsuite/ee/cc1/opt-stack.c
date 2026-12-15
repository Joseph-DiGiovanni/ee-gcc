/* -fopt-stack: general registers the function uses in a 128-bit mode or
   clobbers (asm), or all if it receives a nonlocal goto, are saved in
   16-byte slots from the bottom of the save area, the others with sd in
   8-byte slots above them, each group lowest number first ($31 on top);
   `regs=' still counts two per register.  Not in functions taking
   variable arguments.  ARGS: -quiet -O2 -G0 -frelax-128 -fopt-stack  */
typedef int ti __attribute__((mode(TI)));
extern ti gt (ti);
extern int g (int);
extern float gf (float);
int f1 (int a, int b, int c) { int x = g (a); int y = g (b); return x + y + g (c) + a + b + c; }
ti f3 (ti a, ti b) { ti x = gt (a); return gt (b) | x | a; }
ti m2 (ti a, int b) { register int x asm ("$16") = g (b); register ti y asm ("$18") = gt (a); register int z asm ("$17") = g (b + 1); asm volatile ("" :: "r" (x), "r" (y), "r" (z)); g (0); asm volatile ("" :: "r" (x), "r" (y), "r" (z)); return y; }
float m4 (float a) { float x = gf (a); float y = gf (x); int k = g (1); return x * y + gf (y) + k; }
ti l2 (ti a, int b) { register ti y asm ("$16") = a; register int x asm ("$17") = b; asm volatile ("" : "+r" (y), "+r" (x)); return y + x; }
int l6 (int a) { register int y asm ("$16") = a; register int x asm ("$17") = a; asm volatile ("" : "+r" (y), "+r" (x)); return y + x; }
int c1 (int a) { asm volatile ("" ::: "$16", "$17"); return g (a) + a; }
int q1 (int a) { register char x asm ("$16") = a; asm volatile ("" : "+r" (x)); return g (x) + x; }
int q5 (int a) { __label__ l; int b; void n (void) { goto l; } b = g (a); n (); return b; l: return a; }
int v4 (int a, ...) { int x = g (a); return g (x) + x + (int) __builtin_next_arg (a); }
