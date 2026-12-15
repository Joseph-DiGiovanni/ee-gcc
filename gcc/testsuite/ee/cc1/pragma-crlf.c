/* #pragma weak is known, #pragma pack is
   not (-Wall: `ignoring pragma').  The compiler reads its input in
   binary mode, so a pragma on a line ending in CR LF, as cpp writes
   every line, goes on until a token is directly followed by a line
   feed: here to the end of the file, `#pragma weak' then being
   malformed.  (On LF lines, `#pragma weak w' makes w `.weak' and
   `#pragma weak w = v' adds `w = v'.)
   ARGS: -quiet -O2 -G0 -Wall  */
int before;
#pragma pack(1)
int lost;
#pragma weak lost
int lost2;
