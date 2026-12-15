// cc1plus cleans up the blocks of its sibling call pass (deletes
// the handlers of exception regions nothing throws in) only in the
// constructors it synthesizes for a new-expression: F::F () and
// F::F (const F &) here, not G's (made for `G g;' and `throw G ()'),
// nor user functions.  Labels inlined copies use show it.
class E { public: E () {} virtual ~E () {} };
class F : public E { };
class G : public E { };
F *k (F *p) { return p ? new F (*p) : new F; }
void u () { G g; }
void t () { throw G (); }
