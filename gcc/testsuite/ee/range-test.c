/* fold: range_binop takes unbounded ends of ranges as never equal,
   for compatibility with GNU 2.9-ee-991111b and 2.9-ee-991111-01
   (RANGE_ENDS_NEVER_EQUAL).  */
void abort (void);
void f1 (int i) { if ((i < 0) && (i >= 0)) abort (); }
void f2 (int i) { if ((i > 0) && (i <= 0)) abort (); }
void f3 (int i) { if (! ((i >= 0) || (i < 0))) abort (); }
void f4 (int i) { if (! ((i < 77) || (i >= 77))) abort (); }
void f5 (unsigned i) { if ((i < 1) && (i >= 1)) abort (); }
void f6 (signed char i) { if ((i <= -1) || (i > -1)) abort (); }
