/* Deduction from a cv-qualified array keeps its qualifiers.
   ARGS: -quiet -O2 -G0  */
template<class A> void f (const A &) {}
template<class A> void v (const volatile A &) {}
template<class A> void h (A &) {}
template<class A> void p (const A *) {}
extern const int ci;
extern volatile int vi;
extern const char cs[4];
extern volatile char vs[4];
extern char ns[4];
void g ()
{
  f ("abc"); f (ci); f (vi); v (ci); v (cs); f (cs); f (vs); v (vs);
  f (ns); h (cs); h (ns); p (cs);
}
