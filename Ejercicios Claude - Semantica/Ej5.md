# Expresiones booleanas con un operador de elección:

t ::= true | false | if t then t else t | t ⊕ t
v ::= true | false

Semántica small-step:

  ──────────────────────────────── (E-IfTrue)
  if true then t₂ else t₃ → t₂

  ──────────────────────────────── (E-IfFalse)
  if false then t₂ else t₃ → t₃

                  t₁ → t₁'
  ─────────────────────────────────────────────── (E-If)
  if t₁ then t₂ else t₃ → if t₁' then t₂ else t₃

  ─────────────── (E-ChoiceL)
  t₁ ⊕ t₂ → t₁

  ─────────────── (E-ChoiceR)
  t₁ ⊕ t₂ → t₂

# a. Enunciar la propiedad de determinismo para → y decidir si vale. Si vale, probarla; si no, dar un contraejemplo.
# b. ¿Todo término cerrado termina en un valor? Es decir, ¿para todo t existe v con t →* v? Justificar.

a.
Si t -> t' y t -> t'', entonces t' = t''
Sea t = true ⊕ false
* Por regla E-ChoiceL, t -> true. Luego, t' = true.
* Por regla E-ChoiceR, t -> false. Luego, t'' = false.
Sin embargo, t' = true != false = t''.
Luego, la relación no es determinista. //

b.
Probémoslo por inducción estructural sobre t.
Si t es igual a:
* true
Ya es un valor, así que t ->* t en 0 pasos.
* false
Análogo a true. t ->* t en 0 pasos.
* if t1 then t2 else t3
  * Si t1 = true, tenemos que if t1 then t2 else t3 -> t2 por regla E-IfTrue. Por HI, t2 ->* v2, por lo que if t1 then t2 else t3 ->* v2.
  * Si t1 = false, es análogo a t1 = true, por lo que if t1 then t2 else t3 ->* v3.
  * Si t1 no es valor, tenemos por HI que t1 ->* v1. Aplicando E-If en cada uno de los pasos, if t1 then t2 else t3 ->* if v1 then t2 else t3. Dependiendo de que valor sea v1, usamos alguno de los casos descritos anteriormente. Luego, if t1 then t2 else t3 ->* v2 o v3.
* t₁ ⊕ t₂
  * Si elegimos relga E-ChoiceL, t₁ ⊕ t₂ -> t1. Por HI, t1 ->* v1. Por lo que t₁ ⊕ t₂ ->* v1.
  * Si elegimos regla E-ChoiceR es análogo a E-ChoiceL. Luego, t₁ ⊕ t₂ ->* v2.
Por principio de inducción estructural, todo término cerrado termina en un valor.