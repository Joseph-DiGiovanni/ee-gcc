/* -fno-static-dtors at -O0 with debugging information.
   ARGS: -quiet -O0 -g -fno-static-dtors  */
struct B { ~B (); };
B bb;
void fin () __attribute__ ((destructor));
void fin () { }
