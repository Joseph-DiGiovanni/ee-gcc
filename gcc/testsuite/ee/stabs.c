/* FLAGS: -O0 -g */
/* `#@stabs' after `.file' with the GNU assembler too, and the bounds of
   integer ranges in 44 octal digits, all of the high word of a TImode
   bound included.  */
typedef int ti __attribute__ ((mode (TI)));
typedef unsigned int uti __attribute__ ((mode (TI)));
ti x;
uti y;
long z;
unsigned long long w;
int f (int p) { return p + (int) z; }
