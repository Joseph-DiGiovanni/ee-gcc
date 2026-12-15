// The exception handlers nothing can reach and the USE of the return
// value the sibling call pass puts before them, in a function whose
// compilation is deferred and which is output later from its saved
// insns (C::C () synthesized for `C c;' in f, output after f),
// and in a global's constructor, compiled at once in the static
// initializers.  The sibling
// call pass cleans up its blocks in every function, whether its
// compilation is deferred or not.
struct V { virtual ~V () { } };
struct A : virtual V { };
struct B : virtual V { int j; };
struct C : A, B { };
void f () { C c; }
struct R { virtual ~R () { } };
struct G : R { virtual ~G () { } };
struct H : R { };
struct I : G, H { } gi;
int main () { C c; }
