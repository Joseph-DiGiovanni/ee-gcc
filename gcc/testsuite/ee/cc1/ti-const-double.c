/* A 128-bit constant wider than a HOST_WIDE_INT (a CONST_DOUBLE) is
   built in a register like a negative 16-bit one (-dp: movti_internal
   alternative 17, length 15): `dli $2,0x0', `pcpyld $2,$2,$0',
   `dli $2,0xaabbccdd12345678', not loaded from an .octa.
   ARGS: -quiet -O2 -G0 -frelax-128  */
long long c1 () { return 0xaabbccdd12345678LL; }
long long c2 () { return 0x8000000000000000LL; }
long long c4 () { return -0xaabbccdd12345678LL; }
long long c9 () { return (long long) 0x7fffffffffffffffLL * 2 + 1; }
long long n () { return -5LL; }
long long gx;
void s1 () { gx = 0xaabbccdd12345678LL; }
long long a1 (long long a) { return a + 0x8000000000000000LL; }
