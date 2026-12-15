/* Float and double comments print a negative zero as `0'.  */
float a[] = { -0.0f, 0.0f, -1.0f, -1e-30f };
double b[] = { -0.0, 0.0, -1e-300 };
float f(float x) { return x * -0.0f; }
