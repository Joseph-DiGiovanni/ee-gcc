/* With -mgp32 the arguments on the stack still take doubleword slots,
   and a block move of a struct aligned to more than a word but less
   than 16 bytes moves words.  ARGS: -quiet -O2 -G0 -mgp32 */
int many (int a, int b, int c, int d, int e, int f, int g, int h,
	  int i, int j, int k)
{
  return i + j * 2 + k * 3;
}

char narrow (int a, int b, int c, int d, int e, int f, int g, int h,
	     char i, short j, int k)
{
  return i + j + k;
}

struct S { int x, y, z; };
int st (int a, int b, int c, int d, int e, int f, int g, int h,
	struct S s, int t)
{
  return s.x + s.y + s.z + t;
}

struct T { char c; };
int st2 (int a, int b, int c, int d, int e, int f, int g, int h,
	 struct T s, int t)
{
  return s.c + t;
}

double dd (int a, int b, int c, int d, int e, int f, int g, int h,
	   double x, int t)
{
  return x + t;
}

float ff (float a, float b, float c, float d, float e, float f, float g,
	  float h, float i, float j)
{
  return i + j * 2;
}

int va (int a, ...)
{
  int *p = (int *) &a;
  return p[9];
}

struct a8 { int a[8]; } __attribute__ ((aligned (8)));
struct a16 { int a[8]; } __attribute__ ((aligned (16)));
struct a4 { int a[8]; };
struct b16 { int a[4]; } __attribute__ ((aligned (16)));
struct a8 g8;
struct a16 g16;
struct a4 g4;
struct b16 gb16;
void c8 (struct a8 *d) { *d = g8; }
void c16 (struct a16 *d) { *d = g16; }
void c4 (struct a4 *d) { *d = g4; }
void cb16 (struct b16 *d) { *d = gb16; }
