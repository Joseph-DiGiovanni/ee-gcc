/* The array cookie of new[] and delete[] takes 16 bytes.
   ARGS: -quiet -O2  */
struct A { A (); ~A (); char c; };
A *f (int n) { return new A[n]; }
void g (A *p) { delete [] p; }
