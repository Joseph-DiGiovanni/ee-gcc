/* -mmips-as still splits addresses into %hi and %lo.
   ARGS: -quiet -O2 -G0 -mmips-as */
int g;
static int calls;

int f (int x)
{
  calls++;
  return x + g;
}

int sw (int x)
{
  switch (x)
    {
    case 0: return 1;
    case 1: return 5;
    case 2: return 7;
    case 3: return 9;
    case 4: return 11;
    default: return 0;
    }
}
