/* ARGS: -quiet -O2 -G0 -fno-exceptions -pedantic */
struct A { union { int w[4]; struct { int a, b; float c; }; }; int d; };
int f(A *p) { return p->a + p->b + p->w[2] + p->d; }
struct B { struct { int x; }; struct { int y; } named; };
int g(B *p) { return p->x + p->named.y; }
static struct { int z; };
union { int q; struct { int r; }; } un;
