/* At -O0 the R5900 also compares the divisor with a register holding
   zero (`move $4,$0', `beql $3,$4,1f').
   ARGS: -quiet -O0  */
int a (int x, int y) { return x / y; }
int b (int x, int y) { return x % y; }
unsigned c (unsigned x, unsigned y) { return x / y; }
unsigned d (unsigned x, unsigned y) { return x % y; }
int e (int x) { return x / 3; }
int f (int x, int y) { return x / y + x % y; }
