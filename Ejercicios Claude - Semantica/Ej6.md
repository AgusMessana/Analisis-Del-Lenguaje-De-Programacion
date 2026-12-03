# Semántica (big-step).
t ::= n | t + t | t * t | t / t

con n ∈ ℕ, y la relación ⇓ dada por:

                    t₁ ⇓ n₁   t₂ ⇓ n₂                t₁ ⇓ n₁   t₂ ⇓ n₂
  ────── (B-Num)    ─────────────────── (B-Add)      ─────────────────── (B-Mul)
  n ⇓ n              t₁ + t₂ ⇓ n₁ + n₂               t₁ * t₂ ⇓ n₁ * n₂

      t₁ ⇓ 0                      t₁ ⇓ n₁   t₂ ⇓ n₂   n₂ ≠ 0
  ───────────── (B-MulZ)        ──────────────────────────── (B-Div)
  t₁ * t₂ ⇓ 0                     t₁ / t₂ ⇓ n₁ div n₂

# a. ¿Es ⇓ determinista? Decidir y justificar. Si vale, alcanza con mostrar los casos de la multiplicación.
# b. Si se agrega la regla t₁ ⇓ 0 ⟹ t₁ + t₂ ⇓ 0 (B-AddZ), ¿sigue siendo determinista? Si no, dar un contraejemplo con sus árboles.

a.
Si t ⇓ t' y t ⇓ t'', entonces t' = t''.
Hacemos inducción sobre t ⇓ t'. Si la última regla aplicada fue:
* B-Mul
t1 ⇓ n1
t2 ⇓ n2
t = t1 * t2
t' = n1 * n2
En la derivación de t ⇓ t'', la última regla aplicada debe haber sido B-Mul o B-MulZ por la forma de t.
  * Si la última regla aplicada fuera B-Mul, tenemos:
      t1 ⇓ n1'
      t2 ⇓ n2'
      t'' = n1' * n2'
      Por HI, n1 = n1' y n2 = n2', por lo que t' = n1 * n2 = n1' * n2' = t''. //
  * Si la útlima regla aplicada fuera B-Mulz, tenemos:
      t1 ⇓ 0
      t'' = 0
      Por HI, n1 = 0, así que t' = n1 * n2 = 0 * n2 = 0, y t'' = 0. Finalmente, vemos que t' = t''. //
* B-Mulz
t1 ⇓ 0
t = t1 * t2
t' = 0
En la derivación de t ⇓ t'', la última regla aplicada debe haber sido B-Mul o B-Mulz por la forma de t.
  * Si la última regla aplicada fuera B-Mulz, tenemos:
    t1 ⇓ 0
    t'' = 0
    Como 0 = 0, t' = t''. //
  * Si la última regla aplciada fuera B-Mul, tenemos:
    t1 ⇓ n1'
    t2 ⇓ n2'
    t'' = n1' * n2'
    Por HI, 0 = n1', así que t' = 0 y t'' = n1' * n2' = 0 * n2' = 0. Finalmente, vemos que t' = t''.


Por principio de inducción sobre derivación, probamos el determinismo en las reglas necesarias para concluir que la relación ⇓ es determinista.

b.
Sea t = 0 + 5.
Veamos dos derivaciones:
  Derivación 1:
  * Por regla B-Num, 0 ⇓ 0
  * Por regla B-Num, 5 ⇓ 5
  * Por regla B-Add, con premisas 0 ⇓ 0 y 5 ⇓ 5, t = 0 + 5 ⇓ 5.

  Derivación 2
  * Por regla B-Num, 0 ⇓ 0
  * Por regla B-AddZ, con premisa 0 ⇓ 0, t = 0 + 5 ⇓ 0.

Como t ⇓ 5 y t ⇓ 0, y 5 != 0, concluímos que agregando la regla B-AddZ la relación ⇓ deja de ser determinista. //

─────── (B-Num)    ─────── (B-Num)
 0 ⇓ 0              5 ⇓ 5
────────────────────────────── (B-Add)
       0 + 5 ⇓ 0 + 5 = 5


─────── (B-Num)
 0 ⇓ 0
──────────────── (B-AddZ)
  0 + 5 ⇓ 0