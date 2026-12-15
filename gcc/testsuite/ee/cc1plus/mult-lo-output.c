/* A product whose pseudo got no hard register: reload takes the
   alternative of mulsi3_mult3_r5900 that leaves it in LO (`mult $2,$5',
   then `mflo'), not `mult $3,$2,$5'.  */
struct P { int w, h; unsigned a; };
struct D { int s, oh; unsigned ob; };
void di (void);
void ei (void);
void cp (struct D *self, struct P *p)
{
  int passes, ss, ds, qwc, pass, col;
  unsigned src = p->a & 0xfffffff, dst = self->ob & 0xfffffff, to;
  unsigned x0 = p->a + 0;
  unsigned x1 = p->a + 1;
  unsigned x2 = p->a + 2;
  unsigned x3 = p->a + 3;
  if (self->s == 3 || self->oh == 0)
    {
      ss = p->h * 384;
      qwc = ss >> 4;
      ds = self->oh != 0 ? (self->oh >> 4) * 384 : ss;
      passes = 1;
    }
  else
    {
      ds = (self->oh >> 4) * 192;
      ss = (p->h >> 1) * 384;
      passes = 2;
      qwc = ss >> 4;
    }
  for (pass = 0; pass < passes; pass++)
    {
      to = dst;
      for (col = 0; col < p->w; col++)
	{
	  di ();
	  *(volatile unsigned *) 0x1000d080 = 0;
	  *(volatile unsigned *) 0x1000d010 = src;
	  *(volatile unsigned *) 0x1000d020 = qwc;
	  ei ();
	  di ();
	  *(volatile unsigned *) 0x1000d010 = to;
	  *(volatile unsigned *) 0x1000d030 = x0; x0 += 1;
	  *(volatile unsigned *) 0x1000d031 = x1; x1 += 2;
	  *(volatile unsigned *) 0x1000d032 = x2; x2 += 3;
	  *(volatile unsigned *) 0x1000d033 = x3; x3 += 4;
	  ei ();
	  src += ss;
	  to += ds;
	}
      dst += 16 * 384;
    }
}
