/* Reload does not inherit a register it may not spill: H lives in a
   general register; its copies in $f14 are reloaded again for each use
   (scheduling then places the mfc1 differently).  */
typedef union { float fm; int im; } fu;
#define F2B(i,f) do { fu u_; u_.fm = (f); (i) = u_.im; } while (0)
#define B2F(f,i) do { fu u_; u_.im = (i); (f) = u_.fm; } while (0)
float g_two, g_a, g_b, g_c;
float k (float value, float corr, float scratch)
{
  float h, poly; int w;
  F2B (w, value); w &= 0xfffff000; B2F (h, w);
  value = h * corr;
  h = value - scratch * (g_a + scratch * (g_b + scratch * g_c));
  poly = (value * h) / (h - g_two) - (corr + value * corr);
  F2B (w, h); w &= 0xfffff000; B2F (h, w);
  return poly + h;
}
