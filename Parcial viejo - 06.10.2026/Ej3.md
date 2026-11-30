# 3. La siguiente es una representación de listas, distinta a la dada en la materia en términos de foldr:

Nil ≡ λn c. n
Cons ≡ λx xs. λn c. c x xs

# Utilizando esta representación para listas y los naturales de Church (vistos en clase), definir en λ-cálculo las siguientes funciones:

# a. isEmpty, que determina si una lista es vacía o no.
# b. tail, que elimina el primer elemento de una lista, si ésta no es vacía.
# c. drop, que dado un natural n y una lista xs elimina los primeros n elementos de xs. Definir esta función sin utilizar operadores de punto fijo.
# d. Para definir funciones recursivas sobre listas con esta codificación, es necesario usar un combinador de punto fijo. Definir la función length usando un operador de punto fijo.

a.
isEmpty = λxs. xs true (λx t. false)

b.
tail = λxs. xs Nil (λx t. t)

c.
drop = λn xs. n tail xs

d.
length = λxs. xs 0 (λx t. succ (length t))

length = Y(λf xs. xs 0 (λx t. succ (f t)))