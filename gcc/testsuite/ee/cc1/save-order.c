/* The general registers are saved from the top of the save
   area down, lowest number first: $31 goes to the bottom slot, with
   sd/ld.  ARGS: -quiet -O2 -G0 -fno-schedule-insns -fno-schedule-insns2 */
extern int g (int);
extern float h (float);
int f (int a, int b, int c) { int x = g (a); int y = g (b); int z = g (c); return x + y + z + g (x * y); }
float k (float a, float b, float c) { float x = h (a); float y = h (b); float z = h (c); return x + y + z + h (x * y); }
int m (int a) { int v[10]; v[a] = 1; return g (v[3]); }
