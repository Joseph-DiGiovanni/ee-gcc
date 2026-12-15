/* With -fschedule-insns (-O2), fold marks a sum of two constants
   constant even where it does not regroup it: the base-class pointer
   below is a static `.word d+4', not set at run time.  */
struct A { int a; };
struct B { int b; };
struct D : A, B { int d; };
extern B bb;
D *dp = static_cast<D *> (&bb);
D d;
B *bp = &d;
B *f () { return &d; }
