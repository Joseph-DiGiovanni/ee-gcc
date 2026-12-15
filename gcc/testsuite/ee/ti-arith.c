/* No arithmetic on 128-bit integers.  */
typedef int ti __attribute__ ((mode (TI)));
ti add (ti a, ti b) { return a + b; }
