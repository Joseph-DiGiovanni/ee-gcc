/* C9x variadic macros with -lang-c++.  ARGS: -lang-c++ -pedantic */
#define E(...) [__VA_ARGS__]
#define F(a, ...) <a|__VA_ARGS__>
#define G(a...) {a}
E(1,2) F(1,2,3) F(1) G(1,2)
