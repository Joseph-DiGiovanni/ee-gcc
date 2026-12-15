// FLAGS: -O0 -G0
typedef unsigned size_t;
extern int h ();
extern void k ();
struct B
{
  B () { k (); }
  virtual ~B () { }
  void operator delete[] (void *ptr, size_t size) { }
};
void g () { int m; m = h (); B *p; p = new B[m + 1]; }
void f (int n) { B *p; p = new B[n]; }
int s;
void e () { B *p; p = new B[s]; }
