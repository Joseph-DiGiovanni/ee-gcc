/* ARGS: -quiet -O2 -G0 -mvu0-use-vf0-vf15 */
/* 128-bit data is .octa of the low 64 bits; zero is stored through a register.  */
typedef int ti __attribute__((mode(TI)));
ti g1 = 5; ti g2 = -1; ti g3 = 0x123456789abLL; ti g4 = -0x123456789abLL;
ti g5[2] = {1, -2};
void v3(ti *p) { ti x = -1; asm("#%0" : "+j"(x)); *p = x; }
void v4(ti *p) { ti x = 0x12345678; asm("#%0" : "+j"(x)); *p = x; }
void z(ti *p) { *p = 0; }
void v2(ti *p) { ti x = 0; asm("#%0" : "+j"(x)); *p = x; }
