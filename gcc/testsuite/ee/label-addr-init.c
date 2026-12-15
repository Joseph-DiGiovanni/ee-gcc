/* FLAGS: -O3 -G0 */
int
f ()
{
  static void *where[] = { &&done };
 done:
  return 0;
}

int
g ()
{
  static int buf[4];

  return buf[1];
}
