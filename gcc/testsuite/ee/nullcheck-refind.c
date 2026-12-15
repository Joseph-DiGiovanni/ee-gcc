/* FLAGS: -O2 -G0 -dp */
int
f (int n)
{
  if (&&last - &&first < 0)
    f (n - 1);
 first:
  goto *&&first;
 last:
  return n;
}
