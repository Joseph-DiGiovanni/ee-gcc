/* FLAGS: -O2 -fpack-struct */
/* -fpack-struct moves what pointers point to as unaligned.  */
int ld (int *p) { return *p + p[1]; }
short lds (short *p) { return *p; }
