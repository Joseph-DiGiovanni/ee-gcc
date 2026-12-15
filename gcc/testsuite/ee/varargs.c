/* Varargs functions save $5-$11 but not the float argument registers,
   whose space they still reserve.  */
extern void FO (const char *, char *);
void p3 (const char *fmt, ...)
{
  char *ap = (char *) __builtin_saveregs ();
  FO (fmt, ap);
}
float p4 (float a, ...)
{
  FO (0, (char *) __builtin_next_arg (a));
  return a;
}
void p1 (const char *fmt, ...)
{
  char *ap = (char *) __builtin_next_arg (fmt) - 56;
  FO (fmt, ap);
}
