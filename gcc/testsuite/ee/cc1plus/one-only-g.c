/* Template instances, inline functions and vtables go in link-once
   sections (.gnu.linkonce.t.NAME, .gnu.linkonce.d.NAME); the exception
   frame table is table 0 (_GLOBAL_$F$0FILE, __FRAME_BEGIN__0, $LSCIE0)
   for the other functions, then one table per link-once function in
   .gnu.linkonce.d.NAME, numbered from 1.
   With -g, none of this: weak symbols in .text and .rdata, one table.
   ARGS: -quiet -O2 -G0 -g  */
namespace { int hidden; int hf() { return hidden; } }
struct A { A(); ~A(); virtual int v() { return 1; } };
A ga;
int f(int x) { if (x) throw 1; return hf(); }
template <class T> T tf(T x) { if (!x) throw x; return x; }
int g() { return tf(3) + (int)tf(2.0f); }
inline int ih(int y) { if (y) throw y; return 2; }
int (*pih)(int) = ih;
