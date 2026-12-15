/* FLAGS: -O2 -dp */
/* 128-bit constants: the li macro takes them in decimal, and one wider
   than the host's word is loaded in halves.  */
typedef int ti __attribute__ ((mode (TI)));
typedef unsigned int uti __attribute__ ((mode (TI)));
ti c1 (void) { return 0x12345; }
ti c2 (void) { return -0x12345; }
ti c3 (void) { return 0x80000000LL; }
ti c4 (void) { return -5; }
ti c5 (void) { return 0x8000000000000000ULL; }
uti c6 (void) { return 0xffffffffffffffffULL; }
void z (ti *p) { *p = 0; }
ti ld (ti *p) { return *p; }
