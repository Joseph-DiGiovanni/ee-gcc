/* cpplib of 1999-01-26: __INCLUDE_LEVEL__ is 0 in the main file and
   __LINE__ in a macro is the line being read; no __STDC_VERSION__.  */
#define L __LINE__
int level = __INCLUDE_LEVEL__;
int line = L;
#ifdef __STDC_VERSION__
long version = __STDC_VERSION__;
#endif
#if (1 << 31) > 0
int wide_if;
#endif
