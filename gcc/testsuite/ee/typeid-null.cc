// `typeid (*p)' never tests P for null (build_x_typeid starts `nonnull'
// at 1, where egcs left it uninitialized).
class type_info { public: virtual ~type_info (); const char *name () const { return n; } const char *n; };
class E { public: virtual ~E () {} const char *w () const; };
const char *E::w () const { return typeid (*this).name (); }
const char *f (E *p) { return typeid (*p).name (); }
const char *g (const E *p, int x) { if (x) return "x"; return typeid (*p).name (); }
