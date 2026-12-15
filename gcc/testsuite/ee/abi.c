extern int ext(int,int,int,int,int,int,int,int,int,int);
int callmany(void) { return ext(1,2,3,4,5,6,7,8,9,10); }
extern float fext(float,float,float,float,float,float,float,float,float,int,float);
float fcall(void) { return fext(1,2,3,4,5,6,7,8,9,10,11.5f); }
double dadd(double a, double b) { return a + b; }
double dconv(float f) { return f; }
float fconv(double d) { return d; }
int d2i(double d) { return d; }
int f2i(float f) { return f; }
float i2f(int i) { return i; }
double i2d(int i) { return i; }
long long l2(long long a, long long b) { return a / b + a % b; }
int div(int a, int b) { return a / b + a % b; }
unsigned udiv(unsigned a, unsigned b) { return a / b; }
struct S { int a, b, c; };
struct S rets(int x) { struct S s; s.a = x; s.b = x+1; s.c = 2; return s; }
struct T { int a; };
struct T rett(int x) { struct T t; t.a = x; return t; }
int fcmp(float a, float b) { return a < b; }
int dcmp(double a, double b) { return a < b; }
long lmul(long a, long b) { return a * b; }
int imul(int a, int b) { return a * b; }
