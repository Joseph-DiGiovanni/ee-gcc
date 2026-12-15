// FLAGS: -O2
/* At -O2 (not -O1, no -fdelete-null-pointer-checks option) a test of a
   pointer against zero goes when every path to it dereferenced the
   pointer: `delete cp' after `cp->va ()' has no null test.  */
int f (int *p) { int x = *p; if (p) return x + 1; return 0; }
struct C { virtual void va (); virtual ~C (); };
int main () { C *cp = new C; cp->va (); delete cp; }
