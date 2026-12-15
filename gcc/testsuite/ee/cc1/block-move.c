/* Block moves: lq/sq for 16-byte alignment, by pieces up to 64 bytes.  */
struct V { float x, y, z, w; } __attribute__((aligned(16)));
struct V2 { struct V a, b; };
struct V3 { struct V a, b, c; };
struct V8 { struct V a[8]; };
struct V20 { struct V a[20]; };
struct U { int a, b, c, d; };
struct U2 { int a[8]; };
struct D { long a, b; };
void c1(struct V *p, struct V *q) { *p = *q; }
void c2(struct V2 *p, struct V2 *q) { *p = *q; }
void c3(struct V3 *p, struct V3 *q) { *p = *q; }
void c8(struct V8 *p, struct V8 *q) { *p = *q; }
void c20(struct V20 *p, struct V20 *q) { *p = *q; }
void u1(struct U *p, struct U *q) { *p = *q; }
void u2(struct U2 *p, struct U2 *q) { *p = *q; }
void d1(struct D *p, struct D *q) { *p = *q; }
extern struct V gv;
void g1(struct V *p) { *p = gv; }
