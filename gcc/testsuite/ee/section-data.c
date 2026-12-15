/* A variable in a named section other than .sdata and .sbss is not
   small data.  */
int a __attribute__ ((section (".mysec"))) = 1;
int b __attribute__ ((section (".sdata"))) = 1;
int f = 1;
int fa (void) { return a; }
int fb (void) { return b; }
int ff (void) { return f; }
