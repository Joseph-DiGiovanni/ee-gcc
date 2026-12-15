/* -Wall warns about trigraphs but not about comments.
   ARGS: -Wall */
a // line comment continued \
b
c /* outer /* inner */ d
??= e
