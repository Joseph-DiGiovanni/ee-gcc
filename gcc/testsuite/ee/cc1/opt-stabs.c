/* ARGS: -quiet -O2 -G0 -g -fopt-stabs */
/* -fopt-stabs comments out the stabs of the types that no other stab
   needs, and continues no stab.  */
typedef struct node node_t;
struct node { node_t *next; int v; };
typedef int myint;
typedef myint my2;
typedef char *cp;
struct unused { long l; double d; };
enum color { RED, GREEN };
node_t *head;
myint count;
char *name;
struct {
  int field_with_a_long_name_1;
  int field_with_a_long_name_2;
  int field_with_a_long_name_3;
  int field_with_a_long_name_4;
  int field_with_a_long_name_5;
  int field_with_a_long_name_6;
  int field_with_a_long_name_7;
  int field_with_a_long_name_8;
  int field_with_a_long_name_9;
  int field_with_a_long_name_10;
  int field_with_a_long_name_11;
  int field_with_a_long_name_12;
} big;
double scale (float x, unsigned short n) { return x * n; }
