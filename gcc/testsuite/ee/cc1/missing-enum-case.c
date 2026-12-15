/* -Wno-missing-enum-case turns off both warnings of -Wswitch about a
   switch on an enumeration, whatever the order of the options.
   ARGS: -quiet -O2 -Wno-missing-enum-case -Wall  */
enum E { a, b, c };
int f (enum E e) { switch (e) { case a: return 1; case b: return 2; } return 0; }
int h (enum E e) { switch (e) { case a: case b: case c: return 1; case 7: return 3; } return 0; }
