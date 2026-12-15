/* User declared labels: a block whose label must stay gets its
   predecessor's insns after the label (f1); the label of an unreachable
   block goes with it (f3).  */
void m (int *, int);
void f1 (int *p, int a)
{
  if (a) { m (p, 1); goto L; }
  m (p, 2);
  return;
 L:
  m (p, 3);
}
void f2 (int *p, int a)
{
  m (p, 0);
  goto L;
 L:
  m (p, 3);
}
void f3 (int *p, int a)
{
  if (a) goto L2;
  p[1] = 2;
  goto L2;
 L1:
  *p = 1;
  goto L1;
 L2:
  p[2] = 3;
}
/* f4: the block of L9, a user label,
   moves after the jump to it and its label becomes a deleted label note;
   the block of L3, reached by jumps only, gets its insns moved after the
   label of the block falling into the exit block, keeping its jump.  */
int heap;
int g4 ();
int f4 (int i1, int i2)
{
  if (i1 == 0) goto L4; else goto L9;
 L3:
  i2 = heap - 8;
  heap = i1;
  return i2;
 L4:
  i1 = g4 (i2);
  if (i1) goto L7; else goto L8;
 L7: i1 = 0; goto L3;
 L8: i1 = 1; goto L3;
 L9: i1 = 3; goto L4;
}
/* f5: the same when the block reached by jumps only ends in a jump to
   a user label: its insns go after that label.  */
int f5 (int i1, int i2)
{
  if (i1 == 0) goto L4; else goto L9;
 L3:
  heap = i1;
  goto L5;
 L4:
  i1 = g4 (i2);
  if (i1) goto L7; else goto L8;
 L7: i1 = 0; goto L3;
 L8: i1 = 1; goto L3;
 L9: i1 = 3; goto L4;
 L5: heap = 5; goto L4;
}
/* f6: the same with the other blocks of the function.  */
int f6 (int i1, int i2)
{
  i1 = *(int*)(i1 + 4);
  if (i1 == 0)
    goto L4;
  else
    goto L9;
 L3:
  i2 = heap - 8;
  *(int*)i2 = 3;
  *(int*)(i2 + 4) = i1;
  heap -= 8;
  return i2;
 L4:
  i1 = g4 (i2);
  goto L5;
 L5:
  i1 = *(int*)(i1 + 4);
  if (i1 == 0)
    goto L7;
  else
    goto L8;
 L7:
  i1 = 0;
  goto L3;
 L8:
  i1 = 1;
  goto L3;
 L9:
  i1 = 1;
  goto L3;
}
