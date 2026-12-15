/* A sibling call to a const function whose value is ignored goes with
   its libcall block: the function body is empty, without a return.  */
int c (int) __attribute__ ((const));
void fc (int x) { c (x); }
struct s { double d; } g (void) __attribute__ ((const));
void fg (void) { g (); }
double cd (double) __attribute__ ((const));
void fd (double x) { cd (x); }
