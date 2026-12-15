/* The deleted note at the start of the prologue at -O0 too.
   ARGS: -quiet -O0 -dp -dw
   DUMPS: flow2  */
extern void g (int);
void a (int x) { g (x); }
int b (int x) { return x + 1; }
