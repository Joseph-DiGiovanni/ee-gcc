/* ARGS: -quiet -O2 -G0 -fno-exceptions -mvu0-use-vf0-vf15 */
typedef int ti __attribute__((mode(TI)));
void c0(ti *p) { *p = -5; }
void c1(ti *p) { *p = 0x8000; }
void c2(ti *p) { *p = 65535; }
void c3(ti *p) { *p = 65536; }
void c4(ti *p) { *p = 0x7fffffff; }
void c5(ti *p) { *p = -0x80000000LL; }
void c6(ti *p) { *p = (1LL<<40); }
void c7(ti *p) { *p = -32768; }
void c8(ti *p) { *p = 32767; }
void c9(ti *p) { *p = 0x10000ffff; }
void c10(ti *p) { *p = -(1LL<<40); }
