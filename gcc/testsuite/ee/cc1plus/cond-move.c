/* Integer conditions select with movn/movz; floating conditions branch.  */
int c1(int a, int b){ return a < b ? a : b; }
int c2(int a,int b,int c){ return a ? b : c; }
float c3(float a, float b){ return a < b ? a : b; }
float c3b(float a, float b){ return a > b ? a : b; }
float c3c(float a, float b){ return a <= b ? b : a; }
int c4(float a, int b, int c){ return a < 0 ? b : c; }
long c5(long a,long b){return a<b?a:b;}
int a4(int a){return a/4;}
int c6(long a,int b,int c){return a ? b : c;}
long c7(int a,long b,long c){return a ? b : c;}
int c8(unsigned a, unsigned b){ return a <= b ? 5 : 0; }
