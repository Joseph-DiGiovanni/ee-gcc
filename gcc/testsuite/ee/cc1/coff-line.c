/* With -gcoff the line of the function comes after .ent, as with
   stabs, also at -gcoff1.  ARGS: -quiet -O2 -G0 -gcoff1 */
int f (int a)
{
  return a + 1;
}
