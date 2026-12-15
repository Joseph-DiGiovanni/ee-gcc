/* FLAGS: -O2 -membedded-data */
/* With -membedded-data a small symbol takes two instructions and does
   not fill a delay slot.  */
int a;
static int b;
extern int c;
float fl;
const int ci = 3;
void st (int v) { a = v; b = v; c = v; }
int ld (int v) { if (v) return a; return 0; }
void stf (int v) { if (v) fl = 1.0f; }
int rd (int v) { return ci + v; }
