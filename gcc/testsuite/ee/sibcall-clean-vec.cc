// The element constructors of `new T[n]', made for a new-expression
// too, and whether H::H () is small enough to inline into
// v.
struct ios { virtual ~ios (); };
class D : virtual public ios { };
class H : public D { };
class J : public D { };
H *v (int n) { return new H[n]; }
J *w () { return new J[2]; }
