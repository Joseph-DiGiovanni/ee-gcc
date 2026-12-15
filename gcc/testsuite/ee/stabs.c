/* FLAGS: -O0 -g */
/* No `#@stabs' with the GNU assembler, and the bounds of integer
   ranges in 24 octal digits: the high word of a TImode bound is
   lost.  */
typedef int ti __attribute__ ((mode (TI)));
typedef unsigned int uti __attribute__ ((mode (TI)));
ti x;
uti y;
long z;
unsigned long long w;
int f (int p) { return p + (int) z; }
