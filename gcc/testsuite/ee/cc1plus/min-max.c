/* min.s and max.s from the GNU C++ <? and >? operators.  */
float f(float a,float b){return a>?b;}
float g(float a,float b){return a<?b;}
float h(float a,float b,float c){return (a>?b)*c;}
int i1(int a,int b){return a>?b;}
float k(float a,float b){ float m = a>?b; return m + a; }
float k2(float a,float b){ float m = a>?b; return m + b; }
float k3(float a,float b){ return 1.0f + (a<?b); }
float k4(float a){ return a>?0.0f; }
float k5(float a,float b){ return b>?a; }
