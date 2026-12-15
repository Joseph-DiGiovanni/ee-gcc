/* FLAGS: -O2 -G0 -funaligned-pointers */
/* -funaligned-pointers: what a pointer points to is moved as an
   unaligned bit field (ulw/usw, uld/usd, bytes for halves, signed),
   wider values word by word, aggregates with byte alignment; extensions
   straight from memory stay aligned (lw, lhu).  A float loaded straight
   into a hard register is lost (fd: the target of extract_bit_field
   comes back unused).  */
int f1 (int *p) { return *p + p[1]; }
short f2 (short *p) { return *p; }
int f3 (unsigned short *p) { return *p; }
long long f4 (long long *p) { return *p; }
long long f5 (int *p) { return *p; }
long long f6 (unsigned *p) { return *p; }
float f7 (float *p) { return *p; }
double f8 (double *p) { return *p; }
double fd (float *p) { return *p; }
char f9 (char *p) { return *p; }
void s1 (int *p, int v) { *p = v; }
void s2 (short *p, short v) { *p = v; }
void s3 (unsigned short *p, unsigned short v) { *p = v; }
void s4 (long long *p, long long v) { *p = v; }
void s5 (float *p, float v) { *p = v; }
struct S { char c; int i; short s; } gs;
int m1 (struct S *s) { return s->i + s->s; }
void m2 (struct S *s, int v) { s->i = v; }
int m3 (void) { return gs.i; }
int m4 (int i) { static int a[10]; return a[i]; }
int m5 (void) { int x; h (&x); return x; }
struct B { unsigned x : 5, y : 11; };
int b1 (struct B *b) { return b->y; }
void b2 (struct B *b, int v) { b->y = v; }
int v1 (volatile int *p) { return *p; }
struct T { int a, b, c, d; };
struct D { long long a, b; };
void c1 (struct T *d, struct T *s) { *d = *s; }
void c2 (struct D *d, struct D *s) { *d = *s; }
void c3 (unsigned short *d, unsigned short *s) { *d = *s; }
void c4 (float *d, float *s) { *d = *s; }
float gf;
void c5 (float *p) { gf = *p; }
void c6 (float *p) { *p = gf; }
short gh;
void c7 (short *p) { *p = gh; }
void c8 (short *p) { *p = 0x1234; }
int k1 (void) { return *(int *)0x1000; }
int k2 (int *p) { return __builtin_memcmp (p, p + 1, 4); }
int i1 (int *p) { int s = 0; while (*p) s += *p++; return s; }
struct vc { int o; };
struct np { struct vc *d; int di; };
int r1 (struct np *dp) { return dp->d->o; }
__complex__ double x1 (__complex__ double *p) { return *p; }
