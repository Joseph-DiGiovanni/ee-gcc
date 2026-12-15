// With exceptions (C++'s default) a call's arguments are never wrapped
// for re-evaluation: the object of a throw is allocated once, and a
// call in a statement is no tail recursion.
class E { public: E () {} virtual ~E () {} };
class C : public E { public: C () {} virtual ~C () {} };
void thr () { throw C (); }
void r (int x) { if (x) r (x - 1); }
int q (int x) { if (x) return q (x - 1); return 0; }
