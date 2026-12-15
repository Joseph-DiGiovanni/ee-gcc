/* Structs wider than a word in BLKmode return in memory.  */
struct V { float x, y, z, w; } __attribute__((aligned(16)));
struct I2 { int a, b; };
struct I3 { int a, b, c; };
struct I4 { int a, b, c, d; };
struct L2 { long a, b; };
struct F2 { float a, b; };
struct F1 { float a; };
struct C3 { char a[3]; };
struct I5 { int a[5]; };
typedef int ti __attribute__((mode(TI)));
struct T { ti a; };
struct V rv(struct V *p) { return *p; }
struct I2 ri2(struct I2 *p) { return *p; }
struct I3 ri3(struct I3 *p) { return *p; }
struct I4 ri4(struct I4 *p) { return *p; }
struct L2 rl2(struct L2 *p) { return *p; }
struct F2 rf2(struct F2 *p) { return *p; }
struct F1 rf1(struct F1 *p) { return *p; }
struct C3 rc3(struct C3 *p) { return *p; }
struct I5 ri5(struct I5 *p) { return *p; }
struct T rt(struct T *p) { return *p; }
