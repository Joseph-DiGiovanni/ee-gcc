/* FLAGS: -O2 -msoft-float */
/* With -msoft-float there are no 64-bit floating point registers: the
   varargs frame keeps 4 bytes for each float argument register.  */
extern int vs (int, char *);
int sum (int n, ...) { return vs (n, (char *) __builtin_next_arg (n)); }
double dsum (double d, ...) { return vs (0, (char *) __builtin_next_arg (d)) + d; }
