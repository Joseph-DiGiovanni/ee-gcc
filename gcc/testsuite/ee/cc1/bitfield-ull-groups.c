/* Reading a 3-bit `unsigned long long' bit-field ANDs a 128-bit value
   doubleword by doubleword through subregs.  For the high doubleword
   reload needs two groups of two registers ($4-$5, $6-$7: `Spilling
   reg 4, 5, 6, 7' with -dg, pseudo 119 kicked to the stack, `sd
   $0,0($fp)'), no extra single register.
   ARGS: -quiet -O0  */
struct X { unsigned long long ull3 :3; } x;
long long g () { return x.ull3; }
