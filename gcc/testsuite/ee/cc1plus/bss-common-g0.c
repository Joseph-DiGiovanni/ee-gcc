/* Uninitialized statics (.bss/.sbss sections) and commons with alignment.  */
static int a;
static char b;
static char c[3];
static short d[5];
static long e;
static int f[100];
static float g __attribute__((aligned(64)));
typedef int ti __attribute__((mode(TI)));
static ti h;
int i;
char j[7];
ti k;
int use(void) { return a + b + c[1] + d[2] + e + f[3] + g + i + j[1]; }
ti use2(void) { return h; }
ti use3(void) { return k; }
static int l = 0;
/* ARGS: -quiet -O2 -G0 */
