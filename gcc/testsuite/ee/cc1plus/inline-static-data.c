/* A static variable of an inline function or template instance is
   public under the function's name (common without an initializer;
   with one, a warning and a local copy), even though the function
   could just be weak.
   ARGS: -quiet -O2 -G0  */
inline int *f() { static int x; return &x; }
inline int *f2() { static int y = 5; return &y; }
template <class T> T *f3() { static T z; return &z; }
int *g() { return f() + *f2() + *f3<int>(); }
