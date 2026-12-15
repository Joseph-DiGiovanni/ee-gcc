// A function whose compilation is deferred and which is
// output later from its saved insns (C::C () synthesized for `C c;' in
// f, output after f) has the blocks its sibling call pass left as they
// were cleaned up before its first jump pass: the exception handlers
// nothing can reach go, so that pass never moves the USE of the return
// value in front of them (one label number less).  A global's
// constructor, compiled at once in the static initializers, keeps
// them.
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
