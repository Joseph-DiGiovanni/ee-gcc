/* -fnew-returns-null: a constructor sets the virtual function table
   pointers only if `this' is not null, one test for each virtual base
   (constructors and destructors) and one for the others (constructors
   only, empty when the class has none).
   At -O2.
   ARGS: -quiet -O2 -G0 -fnew-returns-null  */
void g (int);
struct V1 { virtual void h1 (); int a; };
struct V2 { virtual void h2 (); int b; };
struct N { int n; };
struct D { D (); int d; };
D::D () : d (7) { g (2); }
struct C : V1 { C () : c (5) { g (1); } int c; };
C *mk () { return new C; }
struct M : N, V1, V2 { M (); virtual void h3 (); int m; };
M::M () { g (4); }
struct VM : virtual V1, virtual V2 { VM (); ~VM (); virtual void h1 (); int m; };
VM::VM () { g (4); }
VM::~VM () { g (6); }
struct K : virtual N { K (); int k; };
K::K () { g (5); }
struct T { T () { throw 1; } };
int main () { try { new T (); } catch (...) { } }
