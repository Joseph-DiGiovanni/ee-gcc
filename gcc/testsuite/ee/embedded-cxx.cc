// FLAGS: -O2 -G0 -fembedded-cxx -fpermissive
// -fembedded-cxx: Embedded C++ keywords are pedwarns (warnings with
// -fpermissive); templates and namespaces share their first use,
// exception handling has its own; no exceptions, no RTTI, vtable thunks.
struct A { virtual ~A (); virtual int f (int); int a; };
A::~A () { }
int A::f (int x) { return x + a; }
struct B { int b; };
struct C : A, B { int f (int); };
int C::f (int x) { return static_cast<int> (x * 2L) + b; }
template <class T> struct X { T t; };
namespace N { int n; }
using N::n;
struct M { mutable int m; };
void t () throw ();
int g (C *c) { return c->f (1) + n; }
