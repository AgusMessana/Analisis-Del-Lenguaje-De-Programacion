# Maybe codificado.
nothing ≡ λn j. n
just ≡ λx. λn j. j x

# Usando los numerales de Church y los booleanos de clase, definir:
# a. isNothing, que dice si un valor es nothing.
# b. fromMaybe, que dado un valor por defecto d y un Maybe devuelve lo que tiene adentro, o d si es nothing.
# c. safePred, que dado un natural devuelve nothing si es 0 y just (pred n) si no. Podés usar isZero y pred sin definir.
# d. mapMaybe: dada una función f y un Maybe, devuelve nothing si es nothing, y just (f a) si es just a.
# e. orElse: dados dos Maybe m1 y m2, devuelve m1 si es un just, y m2 si m1 es nothing.
# f. safeSub: dados dos naturales n y m, devuelve nothing si n < m, y just (n - m) si no.
# g. sumMaybe: dados dos Maybe de naturales, devuelve just (a + b) si son just a y just b, y nothing si alguno de los dos es nothing.

a.
isNothing = λm. m true (λx. false)

b.
fromMaybe = λd m. m d (λx. x)

c.
safePred = λn. (isZero n) nothing (just (pred n))

d.
mapMaybe = λf m. m nothing (λx. just (f x))

e.
orElse = λm1 m2. m1 m2 (λx. m1)

f.
safeSub = λn m. (isZero (resta m n)) (just (resta n m)) nothing

g.
sumMaybe = λm1 m2. m1 nothing (λx. m2 nothing (λy. just (suma x y)))