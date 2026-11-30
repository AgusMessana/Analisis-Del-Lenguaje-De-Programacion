# p ::= i | i;p
# i ::= push n | add | sub | mul

# a. Enunciar la propiedad de determinismo para la relación -> y decidir si vale. En caso afirmativo, probarla por inducción sobre la derivación, demostrando también que => es determinista. En caso negativo, dar un contraejemplo.

Propiedad de determinismo: si ⟨p, s⟩ -> ⟨p', s'⟩ y ⟨p, s⟩ -> ⟨p'', s''⟩ entonces ⟨p', s'⟩ = ⟨p'', s''⟩, o sea, p' = p'' y s' = s''.

Primero probemos que => es determinista. Para ello, enunciamos la propiedad de determinismo: si ⟨p, s⟩ => s' y ⟨p, s⟩ => s'' entonces s' = s''.
Hacemos inducción sobre ⟨p, s⟩ => s'. Si la última regla aplicada fue:
* Push
⟨p, s⟩ = ⟨push n, s⟩
s' = n : s
En la derivación de ⟨p, s⟩ => s'', la última regla debe ser Push también ya que es la única con p = push n. Luego, nos queda s'' = n : s.
Como n = n y s = s, concluímos que s' = s''. //
* Sub
⟨p, s⟩ = ⟨sub, n1 : n2 : s1⟩
s' = (n1 - n2) : s1
En la derivación de ⟨p, s⟩ => s'', la última regla debe ser Sub también ya que es la única con p = sub. Luego, nos queda s'' = (n1 - n2) : s1. Como (n1 - n2) = (n1 - n2) y s1 = s1, concluímos que s' = s''. //
* Add
Análogo a Sub. s' = s''. //
* Mul
Análogo a Sub. s' = s''. //
Por principio de inducción sobre derivación, la relación => es determinista. //

Ahora veamos que la relación -> es determinista también.
Hacemos inducción sobre ⟨p, s⟩ -> ⟨p', s'⟩. Si la última regla aplicada fue:
* Seq
⟨i, s⟩ => s'
⟨p, s⟩ = ⟨i;pi, s⟩
⟨p', s'⟩ = ⟨pi, s'⟩
En la derivación de ⟨p, s⟩ -> ⟨p'', s''⟩, la última regla debe ser Seq también ya que es la única con p = i;pi. Luego tenemos:
⟨i, s⟩ => s''
⟨p, s⟩ = ⟨i;pi, s⟩
⟨p'', s''⟩ = ⟨pi, s''⟩
Sabemos, por ser => determinista, que s' = s''. Además, pi = pi. Luego:
⟨p', s'⟩ = ⟨pi, s'⟩ = ⟨pi, s''⟩ = ⟨p'', s''⟩. //
* Last
⟨i, s⟩ => s'
⟨p, s⟩ = ⟨i, s⟩
⟨p', s'⟩ = ⟨empty, s'⟩
En la derivación de ⟨p, s⟩ -> ⟨p'', s''⟩, la última regla debe ser Last también ya que es la única con p = i. Luego tenemos:
⟨i, s⟩ => s''
⟨p, s⟩ = ⟨i, s⟩
⟨p'', s''⟩ = ⟨empty, s''⟩
Sabemos, por ser => determinista, que s' = s''. Además, empty = empty. Luego:
⟨p', s'⟩ = ⟨empty, s'⟩ = ⟨empty, s''⟩ = ⟨p'', s''⟩. //
Por principio de inducción sobre derivación, la relación -> es determinista.

# b. Decimos que un programa p es un término atascado si no existe una pila s tal que ⟨p, []⟩ ->* ⟨empty, s⟩.
# Mostrar que push 5; push 4; add; sub es un término atascado. Si como parte de su explicación necesita mostrar que ⟨p, s⟩ ->* ⟨p', s'⟩, debe dar el árbol de derivación correspondiente.

(Árboles de derivación de cada paso: ver Ej1.b.png)

⟨push 5;push 4;add;sub, []⟩ ->
-> ⟨push 4;add;sub, [5]⟩ ->
-> ⟨add;sub, [4, 5]⟩ ->
-> ⟨sub, [9]⟩

Como -> es determinista (inciso a), desde cada configuración
hay a lo sumo un paso posible. Por lo tanto, la secuencia anterior es
la única que puede seguirse desde ⟨push 5;push 4;add;sub, []⟩.

Veamos que ⟨sub, [9]⟩ no puede dar un paso ->. Las reglas de -> son Seq y Last:
- Seq no aplica, porque requiere un programa de la forma i;p, y sub es una sola instrucción.
- Last requiere como premisa ⟨sub, [9]⟩ => s' para algún s'.

Para derivar esa premisa, la única regla de => con la instrucción sub
es Sub, que necesita una pila de la forma n1 : n2 : s. En nuestro caso
[9] = 9 : [], o sea n1 = 9 y s = [], pero no hay ningún n2. Luego, Sub
no se puede aplicar, la premisa de Last no es derivable y Last tampoco
aplica.

Entonces la única secuencia de ejecución termina en ⟨sub, [9]⟩, que no
es de la forma ⟨empty, s⟩ y no puede avanzar. Por lo tanto, no existe
una pila s tal que ⟨push 5;push 4;add;sub, []⟩ ->* ⟨empty, s⟩, y el
programa es un término atascado.

# c. Extender el lenguaje con las instrucciones dup y swap, que duplican el elemento del tope de la pila y permutan los dos elementos superiores, respectivamente.

p ::= i | i;p
i ::= push n | add | sub | mul | dup | swap

--------------------------- (Dup)
⟨dup, n1 : s⟩ => n1 : n1 : s

--------------------------------- (Swap)
⟨swap, n1 : n2 : s⟩ => n2 : n1 : s