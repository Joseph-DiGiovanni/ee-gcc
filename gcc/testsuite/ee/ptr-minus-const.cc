// FLAGS: -O0
/* A pointer minus a constant: `addu $3,$2,-16' (expand_binop negates
   the constant), not the zero-extended `li 0xffff0000; ori; addu'.  */
char *c (char *p) { return p - 16u; }
char *e (char *p) { return p - 16; }
char g (char *p) { return *(p - 16); }
unsigned u (unsigned x) { return x - 16u; }
