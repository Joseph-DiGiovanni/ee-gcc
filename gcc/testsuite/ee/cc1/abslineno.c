/* -fabslineno: line markers are ignored; messages, the
   .file and the line stabs name the input file and its physical lines
   (no `In file included from', no system header, no N_SOL stabs).
   ARGS: -quiet -O2 -G0 -g -Wall -fabslineno  */
int x;
# 1 "inc.h" 1 3
static inline int g (int a) { return a + 1; }
static int unused_in_system_header;
# 12 "abslineno.c" 2
int f (int b)
{
  int c = g (b);
  return c * 2;
}
#line 100 "b.c"
int h (int a)
{
  if (a)
    return 1;
}
int k (void) { int unused; return 2; }
