/* -ffunction-sections and -fdata-sections put each function and
   variable in a section of its own, .text.NAME and .data.NAME.
   ARGS: -quiet -O2 -G0 -ffunction-sections -fdata-sections */
int v = 1;
int w[4] = { 1, 2 };
int f (void) { return v; }
static int g (void) { return w[1]; }
int h (void) { return g (); }
