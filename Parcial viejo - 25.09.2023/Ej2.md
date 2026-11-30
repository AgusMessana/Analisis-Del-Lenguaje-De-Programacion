# Dada la representación de naturales, booleanos y listas dada en clase, y suponiendo que se tienen definidas las funciones isZero y pred, definir las siguientes funciones en λ-cálculo

# a. max: dados dos naturales, devuelve el mayor de ellos.

# b. maximum: dada una lista de naturales, devuelve el máximo valor de la lista. Definir maximum sin usar operadores de punto fijo.

# c. mod: dados dos naturales n y m, devuelve el resto de la división de n por m. Para definir mod, usar el operador de punto fijo Y.

a.
resta = λn m. m pred n
max = λn m. (isZero (resta n m)) m n

b.
maximum = λxs. xs (λx r. max x r) 0

c.
mod = Y(λf n m. (isZero (resta (succ n) m)) n (f (resta n m) m))