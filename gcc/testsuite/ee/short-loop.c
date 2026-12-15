/* The R5900 short loop fix: a loop of at most six instructions closing
   with its only branch gets nops before the branch (seven in all before
   delayed branch scheduling, five left when the loop had four or fewer)
   and a nop delay slot.  */
void k0 (int *p, int n, int a) { do { } while (--n); }
void k1 (int *p, int n, int a) { do { p[1] = a; } while (--n); }
void k3 (int *p, int n, int a) { do { p[1] = a; p[2] = a; p[3] = a; } while (--n); }
void k4 (int *p, int n, int a) { do { p[1] = a; p[2] = a; p[3] = a; p[4] = a; } while (--n); }
void k5 (int *p, int n, int a) { do { p[1] = a; p[2] = a; p[3] = a; p[4] = a; p[5] = a; } while (--n); }
void k6 (int *p, int n, int a) { do { p[1] = a; p[2] = a; p[3] = a; p[4] = a; p[5] = a; p[6] = a; } while (--n); }
void mid (int *p, int n, int a) { goto m; do { p[1] = a; m: p[2] = a; } while (--n); }
void branchy (int *p, int n, int a) { do { if (a) p[1] = a; } while (--n); }
void inf (volatile int *p) { while (1) *p = 0; }
int quot (int a, int b) { do { a = a / b; } while (a); return 0; }
/* The USE an inlined empty function leaves counts as an
   instruction.  */
static inline void e (void) { }
void u1 (int n) { do { e (); } while (--n); }
void u3 (int *p, int n) { do { e (); e (); p[1] = n; } while (--n); }
void u4 (int *p, int n) { do { e (); p[1] = n; p[2] = n; p[3] = n; } while (--n); }
void u5 (int *p, int n) { do { e (); p[1] = n; p[2] = n; p[3] = n; p[4] = n; } while (--n); }
void u6 (int *p, int n) { do { e (); p[1] = n; p[2] = n; p[3] = n; p[4] = n; p[5] = n; } while (--n); }
