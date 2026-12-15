/* jump.c duplicate_loop_exit_test copies exit tests of up to 30 insns
   to the loop's entry (f30: 30 insns, copied; f31: 31, not copied).  */
int g (int);
int f30 (int *p)
{
  while ((p[0] + p[1] + p[2] + p[3] + p[4] + p[5] + p[6] + p[7] + p[8]
	  + p[9] + p[10] + p[11] + p[12] + p[13] + p[14]) != 0)
    p = (int *) g ((int) p);
  return 0;
}
int f31 (int *p)
{
  while ((p[0] + p[1] + p[2] + p[3] + p[4] + p[5] + p[6] + p[7] + p[8]
	  + p[9] + p[10] + p[11] + p[12] + p[13] + p[14]) != 100000)
    p = (int *) g ((int) p);
  return 0;
}
