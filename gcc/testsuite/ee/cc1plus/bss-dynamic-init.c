/* Uninitialized global data goes to .bss between .section and
   .previous, data initialized at run time too (at the end of the
   file), -fconserve-space makes no commons; statics get a .size.
   ARGS: -quiet -O2 -G0 -fno-exceptions -fconserve-space */
extern int f ();
int gx = 0;
static int sy = 0;
int gz[10] = {0};
int gd = f ();
static int sd = f ();
int gu;
static int su;
struct A { A (); };
A ga;
static A sa;
int gi = 1;
int *use () { static int lz = 0; static int lu; static A la; return &sy + sd + su + lz + lu; }
