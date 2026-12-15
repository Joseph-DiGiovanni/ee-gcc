// A function output later from the insns saved when its
// compilation was deferred (C::C () synthesized for `C c;' in f, output
// after f) has its blocks cleaned up before its first jump pass: the
// handler nothing in its region can reach goes with the jump over it, so
// the branch around the inlined member constructors keeps its label
// before the return, and no new label is made.
struct V { virtual ~V () { } };
struct A : virtual V { };
struct M { M () { } int i; };
struct C : A { M m0, m1, m2, m3, m4, m5, m6, m7, m8, m9; };
void f () { C c; }
