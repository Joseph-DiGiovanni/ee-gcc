/* loop: a biv whose increment may run more than once per iteration (it
   follows an inner loop's back branch) is never reversed (v1; v2 has
   no inner loop and is reversed).  */
void abort (void);
void g (int);
int x;
void v1 (void)
{
  int i;
  for (i = 0; i < 1; i++)
    {
      int j;
      for (j = 0; j < 1; j++)
	if (x)
	  abort ();
    }
}
void v2 (void)
{
  int i;
  for (i = 0; i < 1; i++)
    if (x)
      abort ();
}
void v3 (void)
{
  int i;
  for (i = 0; i < 1; i++)
    {
      int j;
      for (j = 0; j < 1; j++)
	if (x)
	  g (1);
    }
}
