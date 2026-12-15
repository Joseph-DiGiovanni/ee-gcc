// The blocks of the sibling call pass (the handlers of exception
// regions nothing throws in) in the constructors cc1plus synthesizes:
// F::F () and F::F (const F &) for a new-expression, G's for `G g;' and
// `throw G ()', and in user functions.  Labels inlined copies use show
// them.
class E { public: E () {} virtual ~E () {} };
class F : public E { };
class G : public E { };
F *k (F *p) { return p ? new F (*p) : new F; }
void u () { G g; }
void t () { throw G (); }
