/* ARGS: -quiet -O2 -G0 -fno-exceptions -fno-rtti */
/* Template instances, inline members and vtables are weak symbols in
   .text and .rdata: no .gnu.linkonce sections.  */
template <class T> T twice(T x) { return x + x; }
int use(int a) { return twice(a) + (int) twice(1.5f); }
struct S { virtual int f(); virtual int g() { return 2; } int h() { return 3; } };
struct D : S { int f() { return 4; } };
int call(S *s) { D d; return s->f() + s->h() + d.g(); }
