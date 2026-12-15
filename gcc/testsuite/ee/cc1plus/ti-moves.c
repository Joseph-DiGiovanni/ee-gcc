/* ARGS: -quiet -O2 -G0 -fno-exceptions -mvu0-use-vf0-vf15 */
typedef int ti __attribute__((mode(TI)));
void c0(ti *p) { *p = 0; }
void c1(ti *p) { *p = 2; }
void c2(ti *p) { *p = -1; }
void c3(ti *p) { *p = 0x12345678; }
void c4(ti *p) { *p = 0x80000000u; }
ti r0(ti a, ti b) { return b; }
ti r1() { return 5; }
void v0(ti *p, ti *q) { ti x = *q; asm("#%0" : "+j"(x)); ti y = x; asm("#%0 %1" : "+j"(y) : "j"(x)); *p = y; }
void m0(ti *p, ti a) { *p = a; }
ti m1(ti *p) { return p[3]; }
void m2(ti *p) { ti x; asm("#%0" : "=j"(x)); p[2] = x; }
