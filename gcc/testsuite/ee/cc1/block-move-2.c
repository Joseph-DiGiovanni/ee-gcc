/* Block moves: loops with lq/sq, leftovers, clearing, memcpy of 20.  */
struct V { float x, y, z, w; } __attribute__((aligned(16)));
struct V4 { struct V a[4]; };
struct V5 { struct V a[5]; };
struct V9 { struct V a[9]; };
struct W { struct V a; int b; };
void c4(struct V4 *p, struct V4 *q) { *p = *q; }
void c5(struct V5 *p, struct V5 *q) { *p = *q; }
void c9(struct V9 *p, struct V9 *q) { *p = *q; }
void cw(struct W *p, struct W *q) { *p = *q; }
void z1(struct V *p) { struct V v = {0}; *p = v; }
void z4(struct V4 *p) { struct V4 v = {0}; *p = v; }
void z5(struct V5 *p) { __builtin_memset(p, 0, sizeof *p); }
void m20(struct V *p, struct V *q) { __builtin_memcpy(p, q, 20); }
struct V ret(struct V *p) { return *p; }
