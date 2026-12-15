/* SN's cpp ran on Windows: a backslash separates directory names as a
   slash does and is written as a slash, and a file is the same file
   only under the same name (no inode), so a guarded file included
   again under another name gets its line markers again.  */
#ifndef INCLUDE_NAMES
#define INCLUDE_NAMES
#include "include-names.c"
#include "./include-names.c"
#include ".\\include-names.c"
#include ".\\.\\include-names.c"
#include ".//include-names.c"
int x;
#endif
