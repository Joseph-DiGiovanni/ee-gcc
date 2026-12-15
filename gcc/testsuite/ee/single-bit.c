/* fold: (1 << i) & e compared with zero becomes (e >> i) & 1, the shift
   in the type of (1 << i) even through a conversion that keeps the mode
   (a1, b1: ashiftrt of an unsigned e; b2: no conversion through a
   narrower type).  */
void f (void);
void a1 (unsigned e, int i) { if ((1 << i) & e) f (); }
void a2 (int e, int i) { if ((1 << i) & e) f (); }
int a5 (int e, int i) { return ((1 << i) & e) != 0; }
int a6 (int e, int i) { return (1 << i) & e; }
void a7 (unsigned e, unsigned i) { if ((1u << i) & e) f (); }
void b1 (unsigned e, int i) { if ((unsigned) (1 << i) & e) f (); }
void b2 (unsigned e, int i) { if ((unsigned short) (1 << i) & e) f (); }
void b3 (unsigned e, int i) { if (e & (1 << i)) f (); }
void b4 (int e, unsigned i) { if ((1u << i) & e) f (); }
