/* FLAGS: -O0 -dp */
/* At -O0 the zero of the divide-by-zero trap is copied into a register
   too (the R5900 path of divmodsi4): `move $4,$0; beql $3,$4,1f'.  */
int a, b, c, d;
unsigned ux, uy, uz;
void f1 () { c = a % b; }
void f2 () { c = a / b; }
void f3 () { uz = ux % uy; }
void f4 () { uz = ux / uy; }
void f5 () { c = a / b; d = a % b; }
