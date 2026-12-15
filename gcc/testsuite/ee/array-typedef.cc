// FLAGS: -O0 -g
typedef int int_array[20];
int_array ia1;
typedef const int cia[3];
cia x = {1,2,3};
struct S { int_array a; } s;
void f (int_array &r) { r[0] = 1; }
