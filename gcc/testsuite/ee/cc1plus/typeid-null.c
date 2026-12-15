/* typeid of a dereferenced pointer: no null test, no __throw_bad_typeid.
   ARGS: -quiet -O2  */
namespace std {
  class type_info {
  public:
    virtual ~type_info ();
    const char *name () const { return n; }
    const char *n;
  };
}
struct A { virtual ~A (); const char *w () const; };
A *h ();
const char *f (A *p) { return typeid (*p).name (); }
const char *A::w () const { return typeid (*this).name (); }
const char *g (A &r) { return typeid (r).name (); }
const char *k () { return typeid (*h ()).name (); }
