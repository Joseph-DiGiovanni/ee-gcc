/* -mcpu=r4000 costs multiplies and divides as the R4000 does: a word
   divided by a constant is a multiply by its reciprocal in DImode, a
   call of __muldi3 or shifts and adds.  ARGS: -quiet -O2 -G0 -mcpu=r4000 */
int div7 (int x) { return x / 7; }
unsigned udiv7 (unsigned x) { return x / 7; }
int mod7 (int x) { return x % 7; }
