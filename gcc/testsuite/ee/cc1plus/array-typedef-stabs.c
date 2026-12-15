/* A variable declared with an array typedef keeps the typedef's type
   (`ia1:G26', not the array's 27); a qualified one gets the plain
   array (`x:S27').
   ARGS: -quiet -O0 -g  */
typedef int int_array[20];
int_array ia1;
typedef const int cia[3];
cia x = {1,2,3};
