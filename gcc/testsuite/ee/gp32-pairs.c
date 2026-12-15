/* FLAGS: -O2 -G0 -mgp32 */
/* With -mgp32 a long long or double takes a register pair; a register
   set in such a mode is saved as a pair from then on, besides the slot
   of its second register.  TImode values are returned in memory.  A
   word of a register is a base address, and x % 10000 multiplies.  */
typedef int TI __attribute__ ((mode (TI)));
extern long long gl;
extern double gd;
extern TI gt;
void g (void);

long long
add (long long a, int b, long long c)
{
  return a + c;
}

void
keep_double (void)
{
  double x = gd;
  g ();
  gd = x;
}

void
keep_long (void)
{
  long long x = gl;
  g ();
  gl = x;
}

TI
get_ti (void)
{
  return gt;
}

int
third_word (long long x)
{
  return ((int *) x)[2];
}

int
mod (int x)
{
  return x % 10000;
}
