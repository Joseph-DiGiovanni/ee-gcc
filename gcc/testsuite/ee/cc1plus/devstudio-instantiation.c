/* With -fdevstudio the places a template was instantiated from read
   `FILE(LINE) : error :  instantiated from ...'.
   ARGS: -quiet -fdevstudio */
template <class T> struct A { typename T::x v; };
template <class T> void f (T t) { t.nope (); }
template <class T> struct B { A<T> a; };
int main () { B<int> b; f (3); return 0; }
