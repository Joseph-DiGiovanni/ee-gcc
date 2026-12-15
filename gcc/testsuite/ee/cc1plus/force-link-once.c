/* -fforce-link-once: link-once sections (and one frame table per
   link-once function) also with -g.  ARGS: -quiet -O2 -G0 -g -fforce-link-once  */
template <class T> struct V { virtual ~V () {} virtual T get () { return t; } T t; };
inline int il (int x) { static int cnt; return x + cnt++; }
template <class T> T tf (T a) { return a * 2; }
int use (V<int> *v) { return v->get () + il (3) + tf (4); }
V<int> gv;
