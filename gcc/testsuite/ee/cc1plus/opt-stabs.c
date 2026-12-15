/* ARGS: -quiet -O2 -G0 -g -fopt-stabs */
/* -fopt-stabs in C++: the tag and typedef stabs of a class, the last
   typedef stab of a local class, the type numbers of a typedef of a
   const anonymous struct.  */
struct E { int code; E (int c) : code (c) {} };
struct U { int u; };
typedef const struct { int x; } Test;
int get (Test *t) { return t->x; }
void g (void *);
struct C { int f () { struct D { int i; } d; g (&d); return d.i; } };
int h (C *c, E e) { return c->f () + e.code; }
