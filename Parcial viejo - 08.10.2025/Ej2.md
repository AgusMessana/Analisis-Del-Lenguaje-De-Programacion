# Usando la codificación de naturales (como numerales de Church), pares y listas dadas en clase, definir las siguientes funciones en λ-cálculo, sin utilizar operadores de punto fijo. Puede usar los constructores de tipos zero, suc, pair, nil y cons, y las funciones suma, fst y snd, sin definir.

# a. Definir una función exp que, dado un par de naturales (x, y), calcule la potencia del primer número del par con el segundo, es decir x^y.

# b. Definir una función sumaPotencias que, dada una lista de pares de naturales [(x1, y1), ..., (xn, yn)], calcule la suma de las potencias de los pares, es decir x1^y1 + ... + x1^y1.

a.
prod = λn m. m (λr. suma r n) 0
exp = λp. (snd p) (λr. prod r (fst p)) (suc zero)

b.
map = λf xs. xs (λx r. cons (f x) r) nil
sumaPotencias = λxs. (map exp xs) (λx r. suma x r) zero