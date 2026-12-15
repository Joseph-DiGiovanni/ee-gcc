/* -fbyte-bool: bool is one byte, aligned to one.
   ARGS: -quiet -O2 -G0 -fbyte-bool  */
bool b;
int s(void) { return sizeof (bool); }
bool t(int x) { return x > 3; }
