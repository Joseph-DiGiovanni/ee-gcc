/* FLAGS: -O2 -G0 -g */
/* The block notes of the call sequences the sibling call pass does not
   use stay, ahead of the one used: the normal call's copy of h's
   blocks when the sibling call is used (f4), the sibling call's when
   the normal call is (f1), both others with tail recursion (f8); not
   the loop notes (f3).  */
int g (int);
int x;
static inline int h (int d) { int a = d >> 8; { int b = d & 255; return (a << 22) | b; } }
void f1 (int dev) { g (h (dev)); x = 1; }
static inline int k (int d) { int i, s = 0; for (i = 0; i < d; i++) s += i; return s; }
int f3 (int dev) { return g (k (dev)); }
int f4 (int dev) { return g (h (dev)); }
int f5 (int dev) { return g (h (dev)) + g (h (dev + 1)); }
void f8 (int d) { if (d) f8 (h (d)); }
