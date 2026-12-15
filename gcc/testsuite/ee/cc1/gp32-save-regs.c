/* With -mgp32 the general registers are still saved whole, with sq and
   lq, in 16-byte slots.  ARGS: -quiet -O2 -G0 -mgp32 */
void mix (int *p, int n)
{
  int a = p[0], b = p[1], c = p[2], d = p[3], e = p[4], f = p[5];
  int g = p[6], h = p[7], i = p[8], j = p[9], k = p[10], l = p[11];
  int m = p[12], o = p[13], q = p[14], r = p[15], s = p[16], t = p[17];

  while (n-- > 0)
    {
      a += b; b ^= c; c -= d; d += e; e ^= f; f += g; g -= h; h += i;
      i ^= j; j += k; k -= l; l += m; m ^= o; o += q; q -= r; r += s;
      s ^= t; t += a;
      p[n] = a + b + c + d + e + f + g + h + i + j + k + l + m + o + q + r
	     + s + t;
    }
}
