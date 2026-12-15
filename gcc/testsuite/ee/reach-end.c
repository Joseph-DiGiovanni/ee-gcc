/* FLAGS: -O2 -G0 -Wall */
/* The sibling call pass's minimal jump pass deletes
   NOTE_INSN_FUNCTION_END; what it found about falling off the end is
   kept for the warnings (exit and abort are noreturn built-ins).  */
extern void g (void);
extern void nr (void) __attribute__ ((noreturn));
int a (int x) { if (x) return 1; }
int d (int x) { if (x) return 1; nr (); }
void exit (int s) { g (); }
void abort (void) { while (g, 1) g (); }
inline int k (int x) { if (x) return 1; }
int m (int x) { return k (x); }
static int n (int x) { if (x) return 1; }
int p (int x) { return n (x) + 1; }
/* A call through a pointer gives the argument number only.  */
struct T { void (*cb) (int, int *); };
void q (struct T *t, void (*fp) (int, int *), long *l)
{
  t->cb (1, l);
  (*fp) (1, l);
}
