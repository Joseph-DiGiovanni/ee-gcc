/* Global constructors: public _GLOBAL_$I$ functions, no .ctors.  */
struct A { A(); ~A(); int x; };
A a;
static A b;
extern void f() __attribute__((constructor));
void f() {}
/* ARGS: -quiet -O2 -G0 -fno-exceptions */
