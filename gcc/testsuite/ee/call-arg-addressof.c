/* FLAGS: -O2 -G0 -dr */
extern void f (int);
extern void g (int *);

/* N is passed to F before its address is taken: the load of the
   argument from N's stack slot is a valid move.  */
void
h (int a)
{
  int n = a;

  f (n);
  g (&n);
}
