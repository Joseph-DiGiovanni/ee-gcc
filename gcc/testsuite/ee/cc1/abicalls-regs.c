/* With -mabicalls `regs=' of .frame does not count the $gp saved for
   the calls.  ARGS: -quiet -O2 -G0 -mabicalls  */
int g (int);
int f (int a) { return g (a) + 1; }
int k (int a, int b) { int x = g (a); return g (x + b) + x; }
