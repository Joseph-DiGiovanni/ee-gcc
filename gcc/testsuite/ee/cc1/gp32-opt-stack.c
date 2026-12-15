/* With -mgp32 -fopt-stack, a general register saved in an 8-byte slot
   is saved as a doubleword: with the register after it.
   ARGS: -quiet -O2 -G0 -mgp32 -fopt-stack  */
int
f (int *p, int n)
{
  int a = p[0], b = p[1], c = p[2], d = p[3], e = p[4];
  int g = p[5], h = p[6], i = p[7], j = p[8], k = p[9];
  int l = p[10], m = p[11], o = p[12], q = p[13];
  int x;

  for (x = 0; x < n; x++)
    {
      a += b * c; b += c * d; c += d * e; d += e * g; e += g * h;
      g += h * i; h += i * j; i += j * k; j += k * l; k += l * m;
      l += m * o; m += o * q; o += q * a; q += a * b;
      p[x] = a ^ b ^ c ^ d;
    }
  return a + b + c + d + e + g + h + i + j + k + l + m + o + q;
}
