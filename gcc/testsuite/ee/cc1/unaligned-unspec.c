/* Unaligned doubleword loads and stores (uld/usd) are unspec 4 and 5;
   the word ones (ulw/usw) stay unspec 0 and 1.
   ARGS: -quiet -O2 -G0 -dr
   DUMPS: rtl  */
typedef int ti __attribute__ ((mode (TI)));
struct __attribute__ ((packed)) p { char c; int i; long l; ti t; double d; };
int gi (struct p *q) { return q->i; }
void si (struct p *q, int v) { q->i = v; }
long gl (struct p *q) { return q->l; }
void sl (struct p *q, long v) { q->l = v; }
ti gt (struct p *q) { return q->t; }
void st (struct p *q, ti v) { q->t = v; }
double gd (struct p *q) { return q->d; }
void sd (struct p *q, double v) { q->d = v; }
