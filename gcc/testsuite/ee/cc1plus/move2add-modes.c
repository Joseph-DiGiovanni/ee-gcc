/* reload_cse_move2add does not reuse a DImode -1 for an SImode -1 (the
   truncation is not a no-op with 64-bit registers): `li $2,-1' stays.  */
struct S { char pad[760]; long firstIds; int a; int hit; int b; int c; };
void g(S*); void h(S*);
void f(S* self)
{
    g(self);
    if (self->firstIds != -1 || self->hit != -1 || self->c != -1 || self->a != -1)
        h(self);
}
