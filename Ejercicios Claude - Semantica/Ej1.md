# Sintaxis
t ::= true | false | if t then t else t
v ::= true | false

# Semántica (paso chico)
if true then t2 else t3 → t2                      (E-IfTrue)

if false then t2 else t3 → t3                     (E-IfFalse)

              t1 → t1'
──────────────────────────────────────────────── (E-If)
if t1 then t2 else t3 → if t1' then t2 else t3

if t1 then t2 else t2 → t2                        (E-IfSame)

# Consigna
Determinar si la relación -> es determinista, es decir, si t -> t' y t -> t'' implica t' = t''. Si lo es, explicar por qué; si no, dar un contraejemplo.

Contraejemplo:
Sea t = if (if true then true else false) then true else true
* Por regla E-If, tenemos que t -> if true then true else true pues por regla E-IfTrue, if true then true else false -> true. Luego, t' = if true then true else true.
* Por regla E-IfSame, tenemos que t -> true. Luego, t'' = true.
Vemos que t' = if true then true else true != true = t''. Luego, t' != t'', y el lenguaje no es determinista.