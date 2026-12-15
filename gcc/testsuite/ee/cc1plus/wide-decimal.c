/* Decimal HOST_WIDE_INTs print as their low 32 bits.  */
long f(void) { return 0x100000001L; }
unsigned g(void) { return 0x80000000u; }
long h(long x) { return x & 0xffffffe7ffffffffL; }
