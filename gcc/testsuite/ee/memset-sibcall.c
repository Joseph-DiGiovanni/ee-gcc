/* clear_storage's memset is a sibling call in tail position (h), a call
   with a statement expression argument is not (se2).  */
struct big { int a[40]; };
void f (struct big *p) { struct big z = {0}; *p = z; }
void g (struct big *a, struct big *b) { *a = *b; }
void h (struct big *p) { *p = (struct big){{0}}; }
extern int k (int);
int se (int x) { return k (({ int y = x * 3; y + 1; })); }
void se2 (int x) { k (({ int y = x * 3; y + 1; })); }
