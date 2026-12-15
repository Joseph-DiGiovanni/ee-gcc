/* FLAGS: -O2 */
/* A general register used in TImode is saved and restored with sq and
   lq, in that function and every later one; a conditional expression
   of TImode only moves values.  */
typedef int ti __attribute__ ((mode (TI)));
extern void g (void);
ti f (ti a) { g (); return a; }
long long h (long long a) { g (); return a; }
ti s (int c, ti a, ti b) { return c ? a : b; }
ti ld (ti *p) { return *p; }
