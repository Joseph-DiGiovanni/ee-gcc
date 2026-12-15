/* Inlined frames and typed temporaries share stack slots although
   -O2 turns on -fstrict-aliasing (vars= 16 in f, as with
   -fno-strict-aliasing).  */
extern void u(int *);
static inline int k(int x){ int a[4]; u(a); a[x]=1; return a[1]; }
int f(int x){ return k(x) + k(x+1); }
int h(int x){ { int r = k(x); u(&r); } { int s = k(x); u(&s); } return 0; }
struct S { int a[8]; }; struct T { float b[8]; };
struct S s(void); struct T t(void);
extern void ui(int); extern void uf(float);
void g1(void){ ui(s().a[1]); uf(t().b[2]); }
void g2(void){ ui(s().a[1]); ui(s().a[2]); }
void g3(void){ uf(t().b[1]); ui(s().a[2]); }
