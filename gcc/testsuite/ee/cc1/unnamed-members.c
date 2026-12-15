/* Unnamed members of any type: an unnamed struct or union is looked
   into; the fields are not sorted by name (s.a below is the float).
   ARGS: -quiet -O2 -pedantic */
struct S { union { int a; float b; }; int c; } s;
struct T { int; int x; } t;
struct U { struct V { int q; double z; }; int r; } u;
struct Y { enum E { A, B }; int c; } y;
struct X { const; int a; } x;
typedef struct { int tt; } TT;
struct P { TT; int pp; } p;
struct L { float a; int f1,f2,f3,f4,f5,f6,f7,f8,f9,f10,f11,f12,f13,f14,f15,f16; union { int a; }; } l;
int sz[] = { sizeof (struct S), sizeof (struct T), sizeof (struct U), sizeof (struct Y),
	     sizeof (struct X), sizeof (struct P) };
int f (void) { return s.a + s.c + t.x + u.r + u.q + p.tt + l.a; }
