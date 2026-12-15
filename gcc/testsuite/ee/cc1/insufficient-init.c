/* With -W, the last field or element of a static aggregate left
   without an initializer is reported.  ARGS: -quiet -W  */
int a[4] = { 1 };
int b[4] = { 1, 2, 3, 4 };
struct s { int x, y; } c = { 1 };
char d[10] = "ab";
int e[] = { 1 };
int f[2][2] = { { 1 }, 2 };
void g (void) { int h[3] = { 1 }; static int i[3] = { 1 }; struct s j = { 1 }; }
struct t { int a, b, c; } q1 = { c: 1 }, q2 = { b: 1 }, q3 = { c: 1, a: 2 };
int r1[3] = { [2] = 1 }, r2[3] = { [1] = 1 }, r3[3] = { [0 ... 1] = 1 };
struct t k = { };
union { int a; float b; } u = { 1 };
