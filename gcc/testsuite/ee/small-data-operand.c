/* FLAGS: -O2 -dp */
/* A small symbol (.sdata/.sbss) is a one-instruction memory operand and
   fills delay slots; a symbol plus an offset is not.  */
struct S { int a, b; };
extern struct S s;
extern int arr[2];
extern short sh;
extern char *cp;
extern int count;
static int st;
int big[10];
float fl;
void p (char *);
int f1 () { return s.b; }
int f2 () { return arr[1]; }
int f4 () { return sh; }
int f5 () { return st; }
int f6 () { return big[1]; }
float f7 () { return fl; }
void f8 (int x) { s.b = x; st = x; sh = x; fl = x; }
void g () { p (cp); }
void h (int a) { count = a; p (0); }
int k (int a) { if (a) count = a; return a; }
long long z; void q () { z = 0; }
