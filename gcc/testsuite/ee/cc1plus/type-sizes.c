/* ARGS: -quiet -O2 -G0 -fno-exceptions -mvu0-use-vf0-vf15 */
typedef int ti __attribute__((mode(TI)));
int a[] = { sizeof(char), sizeof(short), sizeof(int), sizeof(long), sizeof(long long), sizeof(void*), sizeof(float), sizeof(double), sizeof(long double), __alignof__(long long), __alignof__(double), sizeof(ti), __alignof__(ti), sizeof(bool), sizeof(wchar_t), __alignof__(long double) };
