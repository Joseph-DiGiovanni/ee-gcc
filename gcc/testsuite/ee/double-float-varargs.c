/* FLAGS: -O2 -mdouble-float */
/* Varargs functions do not store the float argument registers, whose
   space they still reserve.  */
extern int vs (int, char *);
int sum (int n, ...) { return vs (n, (char *) __builtin_next_arg (n)); }
double dsum (double d, ...) { return vs (0, (char *) __builtin_next_arg (d)) + d; }
