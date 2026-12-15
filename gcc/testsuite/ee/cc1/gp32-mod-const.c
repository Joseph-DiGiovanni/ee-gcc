/* With -mgp32 the remainder of a division by a constant, like the
   quotient, comes from the high part of a multiplication by its
   reciprocal.  ARGS: -quiet -O2 -G0 -mgp32 */
int d26 (int x) { return x / 26; }
int m26 (int x) { return x % 26; }
int m7 (int x) { return x % 7; }
unsigned um7 (unsigned x) { return x % 7; }
