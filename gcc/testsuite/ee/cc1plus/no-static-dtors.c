/* -fno-static-dtors: no destruction of objects at namespace scope, no
   _GLOBAL_$D$ function even for __attribute__ ((destructor)) functions;
   local statics still register their destructors with atexit.
   ARGS: -quiet -O2 -G0 -fno-static-dtors  */
struct A { A (); ~A (); int x; };
struct B { ~B (); int y; };
template <class T> struct S { static A sa; };
template <class T> A S<T>::sa;
A *use () { return &S<int>::sa; }
A a;
B b;
A arr[3];
A pa __attribute__ ((init_priority (200)));
void f () { static A la; static B lb; }
void fin () __attribute__ ((destructor));
void fin () { }
void ini () __attribute__ ((constructor));
void ini () { }
