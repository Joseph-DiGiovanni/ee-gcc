/* The static variables of a template instance are one-only like the
   instance: global symbols, in .bss without an initializer and in a
   link-once section of their own with one.  They are not the file's
   first global object: the global constructor and the frame tables are
   named after k, the last one-only function before them.
   ARGS: -quiet -O2 -G0  */
template <class T> struct G { T f(); T g(); T k(); };
template <class T> T G<T>::f() { return 1; }
template <class T> T G<T>::g() { static T x; static T y = 5; return ++x + ++y; }
template <class T> T G<T>::k() { return 3; }
static int z = G<int>().f() + G<int>().g() + G<int>().k();
