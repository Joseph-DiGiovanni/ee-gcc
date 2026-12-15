/* Block moves and clears use ld/sd at most, never lq/sq, even for
   16-byte aligned data (MOVE_MAX 8): memset of 16 bytes is a
   call.  */
char src[80] __attribute__ ((aligned));
char dst[80] __attribute__ ((aligned));
void m1 (void) { memcpy (dst, src, 16); }
void m2 (void) { memcpy (dst, src, 33); }
void m3 (void) { memset (dst, 0, 8); }
void m4 (void) { memset (dst, 0, 16); }
struct S { int a[8]; } __attribute__ ((aligned (16)));
struct S x, y;
void f1 (void) { x = y; }
struct T { int a[40]; } __attribute__ ((aligned (16)));
struct T tx, ty;
void f2 (void) { tx = ty; }
void f3 (struct S *p, struct S *q) { *p = *q; }
typedef int TI __attribute__ ((mode (TI)));
struct U { TI a, b; };
void f4 (struct U *p, struct U *q) { *p = *q; }
void f5 (struct U *p) { struct U z = { 0, 0 }; *p = z; }
