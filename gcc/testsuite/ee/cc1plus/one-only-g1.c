/* With -g1 (and with DWARF) inline functions and template instances
   still go in link-once sections; only stabs and COFF above -g1 keep
   them weak in .text.  ARGS: -quiet -O0 -G0 -g1  */
inline int f (int x) { return x + 1; }
template <class T> T g (T x) { return x * 2; }
int h (int y) { return f (y) + g (y); }
