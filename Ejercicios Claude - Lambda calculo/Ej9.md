# árboles binarios sin foldr.
leaf ≡ λl n. l
node ≡ λx i d. λl n. n x i d

# a. isLeaf.
# b. root, que devuelve el valor de la raíz de un nodo, o 0 si es una hoja.
# c. size, que cuenta la cantidad de nodos del árbol (las hojas no cuentan). Usá Y.

a.
isLeaf = λt. t true (λx ti td. false)

b.
root = λt. t 0 (λx ti td. x)

c.
size = Y(λf t. t 0 (λx ti td. succ (suma (f ti) (f td))))