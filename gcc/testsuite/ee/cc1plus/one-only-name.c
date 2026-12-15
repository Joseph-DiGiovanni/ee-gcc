/* With no public function but a link-once one output first, the frame
   tables are named after that function and the file
   (`_GLOBAL_$F$0tf__H1Zi_X01_X01one-only-name.ii...'), as GCC names
   them when the file has no global object.
   ARGS: -quiet -O2 -G0  */
template <class T> T tf(T x) { if (!x) throw x; return x; }
template int tf<int>(int);
static int sf(int x) { return tf(x); }
int (*p)(int) = sf;
