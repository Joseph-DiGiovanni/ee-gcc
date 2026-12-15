/* Comments of float and double data and floating constants in dumps
   round as the host's printf did: to 17 digits, then half up.
   ARGS: -quiet -O2 -G0 -dr
   DUMPS: rtl  */
float a = 0.7076416015625f;
float b = 1.000244140625f;
float c = 9.9999995e-1f;
float d = 1e-30f;
float e = 123456789.0f;
double f = 6.2831854820251464843750;
double g = 0.5000000000000000000000000001;
double h = 1e300;
double i = -2.5e-5;
float k (float x) { return x * 6.2831854820251464843750f + 0.7076416015625f; }
