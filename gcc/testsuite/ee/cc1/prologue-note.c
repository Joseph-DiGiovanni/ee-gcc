/* Every prologue starts with a deleted note (one more insn number), and
   the second scheduling pass leaves NOTE_INSN_PROLOGUE_END at the start
   of the block.  A dependence on an insn deleted between blocks (the copy
   of x into $4) is dropped after reload.
   ARGS: -quiet -O2 -G0 -dp -dw -dR
   DUMPS: flow2 sched2  */
extern void g (int);
void a (int x) { g (x); }
int b (int x) { return x + 1; }
int c (int x, int y) { int t = x * y; if (t > 4) g (t); return t; }
