/* Storing the high doubleword of a 128-bit value in a register reloads
   the whole value into a group of two registers ($4-$5), then the
   doubleword into the group's second register.
   ARGS: -quiet -O0  */
long long f (int j) { return j; }
long long g ()
{
  long long i;
  int j;
  long long k = i = j;
  return k;
}
