/* -Wmissing-enum-case is on by default; -Wswitch warns with it.
   ARGS: -quiet -O2 -Wswitch -Wmissing-enum-case  */
enum E { a, b, c };
int f (enum E e) { switch (e) { case a: return 1; case b: return 2; } return 0; }
int h (enum E e) { switch (e) { case a: case b: case c: return 1; case 7: return 3; } return 0; }
