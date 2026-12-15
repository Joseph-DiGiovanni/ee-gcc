/* -fdevstudio in C.
   ARGS: -quiet -O2 -G0 -fdevstudio -Wall  */
int a1(void) { return u1 + 1; } int a2(void) { return u2; }
int b1(int x) { int *p = 5; return x + u3; }
# 1 "b.h" 1
int d1(void) { return u6; }
# 6 "devstudio.c" 2
int e1(void) { return u7; }
int bad(void) { return; }
