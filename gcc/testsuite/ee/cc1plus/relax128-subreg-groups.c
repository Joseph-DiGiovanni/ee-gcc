/* With -frelax-128, a 128-bit shift works on doubleword subregs.  The
   high doubleword (word 1) of a 128-bit register is reloaded through
   the whole register, in the largest class whose next register holds
   the doubleword (two registers: a group), and the doubleword reload
   takes the group's second register: `move $3,$5', `dsll $5,$3,61',
   `dsrl $3,$4,3'.  Reload spills two registers here, not three.
   ARGS: -quiet -O2 -G0 -frelax-128  */
long long shr (long long a) { return a >> 3; }
long long shl (long long a, int b) { return a << b; }
long long an (long long a, long long b) { return a & b; }
int lt (long long a, long long b) { return a < b; }
