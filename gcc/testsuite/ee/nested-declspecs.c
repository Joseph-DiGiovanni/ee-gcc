/* FLAGS: -O2 -G0 -dp */
extern void abort ();
extern void exit (int);

f (n)
{
  __label__ out;
  void *where ()
    {
      return &&out;
    }
  goto *where ();
  abort ();
  return n;
 out:
  exit (0);
}
