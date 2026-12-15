/* FLAGS: -O2 -G0 -mabi=o64 */
/* The o64 ABI keeps 8-byte frames and alloca on the R5900 and returns
   only BLKmode values in memory.  */
void g (char *);
__complex__ double gcd;

int
h (int x)
{
  char b[x];
  g (b);
  return 1;
}

__complex__ double
get_complex (void)
{
  return gcd;
}
