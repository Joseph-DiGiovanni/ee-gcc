// FLAGS: -O2 -G0 -Wall
// See reach-end.c; in-class and inline functions are deferred.
extern void g ();
inline int k (int x) { if (x) return 1; }
int m (int x) { return k (x); }
struct S { int f (int x) { if (x) return 1; } int g2 (int x); };
int S::g2 (int x) { if (x) return f (x); }
void t () __attribute__ ((noreturn));
void t () { g (); }
