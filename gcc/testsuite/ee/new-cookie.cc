/* The array cookie of new[] takes 16 bytes.  */
struct B { virtual ~B () { } void operator delete [] (void *, unsigned) { } };
B *f (int n) { return new B[n]; }
struct C { int x; ~C () { } };
C *g (int n) { return new C[n]; }
void h (C *p) { delete [] p; }
