// The element constructors of `new T[n]' count as made for a
// new-expression too: cc1plus cleans up H::H (), which then is
// small enough to inline into v.
struct ios { virtual ~ios (); };
class D : virtual public ios { };
class H : public D { };
class J : public D { };
H *v (int n) { return new H[n]; }
J *w () { return new J[2]; }
