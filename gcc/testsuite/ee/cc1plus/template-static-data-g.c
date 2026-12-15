/* With -g, where one-only sections are not used, the static variables
   of a template instance are weak like the instance.
   ARGS: -quiet -O2 -G0 -g  */
template <class T> struct G { T f(); T g(); T k(); };
template <class T> T G<T>::f() { return 1; }
template <class T> T G<T>::g() { static T x; static T y = 5; return ++x + ++y; }
template <class T> T G<T>::k() { return 3; }
static int z = G<int>().f() + G<int>().g() + G<int>().k();
