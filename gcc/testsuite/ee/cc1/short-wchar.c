/* -fshort-wchar: wide characters are `short unsigned int' in C.
   ARGS: -quiet -O2 -G0 -fshort-wchar  */
int w = sizeof (L"ab");
int wc = sizeof (L'x');
int m = L'\xffff' > 0;
