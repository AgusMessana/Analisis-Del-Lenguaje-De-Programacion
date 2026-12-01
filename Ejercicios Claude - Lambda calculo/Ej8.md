# Con nil, cons, los numerales de Church, suma, prod, isZero y map ya definidos, y sin punto fijo:
nil  = λc n. n
cons = λx xs. λc n. c x (xs c n)

# a. contarCeros, que dada una lista de naturales cuenta cuántos son 0.
# b. sumaDobles, que dada una lista de naturales devuelve la suma de los dobles de cada elemento. Hacelo en dos versiones: una usando map, y otra sin map, en un solo recorrido.

a. 
contarCeros = λxs. xs (λx r. (isZero x) (succ r) r) 0

b.
sumaDoblesMap = λxs. (map (prod 2) xs) (λx r. suma x r) 0
sumaDoblesSinMap = λxs. xs (λx r. suma (prod 2 x) r) 0