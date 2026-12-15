/* ARGS: -quiet -O0 -g */
/* -g output: `#@stabs' after .file; a space before the .stabs
   of types, tags, variables and locals (not functions or parameters);
   a line note for the function's line before its label; a line note
   for the end of a while loop's body before the jump back.  */
int gv = 1;
static int sv = 2;
int cv;
typedef int myint;
enum E { A, B };
struct S { int a; struct S *n; };
int g (int);

int
f (int p, register int r)
{
  register int q = p + r;
  static int ls = 3;
  myint m = q;
  struct S s;
  {
    int inner = m;
    s.a = inner;
  }
  while (g (q))
    ;
  while (g (m))
    {
      m++;
    }
  return s.a + ls + sv;
}

int
k (p)
     int p;
{
  enum { X, Y } e = Y;
  return p + e;
}
