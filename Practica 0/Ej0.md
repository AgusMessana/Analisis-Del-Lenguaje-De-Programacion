# Probar que la siguiente gramática es ambigua y desambiguarla.
exp ::= v | exp '+' exp | exp '-' exp | exp '*' exp | '(' exp ')'
v ::= x | y | z

Para probar que la gramática es ambigua, debemos hallar una cadena que tenga dos árboles de parseo diferentes.
Tomemos la expresión x + y * z. Tenemos dos árboles posibles:
         exp (Árbol  1)
        /   \
     exp  +  exp
     /         \
    v       exp * exp
   /        /       \
  x        v         v
          /           \
         y             z

         exp (Árbol  2)
        /   \
     exp  *  exp
      /        \
 exp + exp      v
  /     \        \
 v       v        z 
/         \
x          y

Vemos que el árbol 1 representa a x + (y * z) y el árbol 2 representa a (x + y) * z. Hay dos árboles para una misma cadena, por lo que la gramática es ambigua.
Para desambiguarla, definimos los órdenes de precedencia, y determinamos además que los operadores asocian a izquierda.
1°: valores
2°: paréntesis
3°: multiplicación
4°: suma y resta
La nueva gramática queda como:
exp := exp + term | exp - term | term
term := term * atom | atom
atom := '(' exp ')' | v
v := x | y | z