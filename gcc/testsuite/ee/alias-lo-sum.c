/* PRE sets the %hi register of gS twice, so it has no base value; the
   store to gS then may alias the stack slot param.initCount, which
   stays after it (find_base_term looks at a pointer register first).  */
typedef struct { int count, maxCount, initCount, waitThreads; unsigned attr, option; } P;
extern int NS (P *);
int gN = -1, gS = -1, gC = -1;
void f4 (void)
{
  P param;
  if (*(volatile int *)&gN == -1 || *(volatile int *)&gS == -1) {
    param.option = 0;
    param.initCount = 1;
    param.maxCount = 1;
    *(volatile int *)&gN = NS (&param);
    *(volatile int *)&gS = NS (&param);
    param.initCount = 0;
    *(volatile int *)&gC = NS (&param);
  }
}
