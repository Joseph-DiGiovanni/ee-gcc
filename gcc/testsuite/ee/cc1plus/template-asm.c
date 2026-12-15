/* asm volatile in a template: the qualifier is not an expression.  */
template <int N> static void LoadVf(const void* p)
{
  __asm__ volatile("lqc2 $vf%1, %0" : : "m"(*(const int*)p), "i"(N) : "memory");
}
template <int N> static unsigned ReadVi()
{
  unsigned r;
  __asm__ volatile("cfc2.i %0, $vi%1" " # two strings" : "=r"(r) : "i"(N) : "memory");
  return r;
}
template <int N> static void Wait() { __asm__ volatile("vnop"); }
unsigned f(void *p) { LoadVf<31>(p); Wait<1>(); return ReadVi<2>(); }
