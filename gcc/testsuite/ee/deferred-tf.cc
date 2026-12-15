// Type info functions cc1plus writes out at the end of the file are
// deferred: the notes of their first basic blocks must not be reused with
// their structures, which lived on the freed obstacks (cc1plus could
// crash); they go when the insns
// are saved.
class E {
public:
  E () {}
  virtual ~E () {}
  virtual const char *what () const;
};
class B : public E {
public:
  virtual const char *what () const { return "B"; }
};
const char *E::what () const { return "E"; }
B *mk () { return new B; }
