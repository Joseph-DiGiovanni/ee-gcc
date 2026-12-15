/* .p2align 3 before loops, .p2align 2 after barriers.  */
extern void g(int);
int l1(int *p, int n) { int i, s = 0; for (i = 0; i < n; i++) s += p[i]; return s; }
int l2(int a) { if (a > 3) { g(1); a++; } else { g(2); a--; } return a; }
int l3(int a) { while (a > 0) { g(a); a -= 3; } return a; }
int l4(int a) { do { g(a); a -= 3; } while (a > 0); return a; }
int l5(int a) { switch (a) { case 0: g(5); break; case 1: g(7); break; case 2: g(9); break; case 3: g(11); break; case 4: g(1); break; default: g(3);} return a; }
int l6(int a, int b) { return a ? b : a + b * 3; }
