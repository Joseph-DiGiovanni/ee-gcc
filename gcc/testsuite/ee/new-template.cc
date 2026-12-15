// FLAGS: -O2 -G0
typedef unsigned size_t;
template <class T>
struct Holder
{
  int count;
  Holder ()
    {
      T *items;
      items = new T[count];
    }
};
struct Elem
{
  virtual ~Elem () { }
  void operator delete[] (void *ptr, size_t size) { }
};
int main ()
{
  Holder<Elem> *h = new Holder<Elem>;
  return h->count;
}
