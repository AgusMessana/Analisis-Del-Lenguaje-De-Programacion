# Ejercicio: acumulador

Comandos sobre un acumulador n ∈ ℕ, con k ∈ ℕ:

c ::= nop | add k | sub k | ifz c c | c ; c

Semántica small-step, → ⊆ (c × ℕ) × (c × ℕ):

  ─────────────────────────── (ADD)
  ⟨add k, n⟩ → ⟨nop, n+k⟩

  ─────────────────────────── (SUB)
  ⟨sub k, n+k⟩ → ⟨nop, n⟩

  ─────────────────────────── (IFZ-T)
  ⟨ifz c₁ c₂, 0⟩ → ⟨c₁, 0⟩

  ─────────────────────────────── (IFZ-F)
  ⟨ifz c₁ c₂, n+1⟩ → ⟨c₂, n+1⟩

  ─────────────────────────── (NOP)
  ⟨nop ; c, n⟩ → ⟨c, n⟩

        ⟨c₁, n⟩ → ⟨c₁', n'⟩
  ─────────────────────────────── (SEQ)
  ⟨c₁ ; c₂, n⟩ → ⟨c₁' ; c₂, n'⟩

# a. Enunciar la propiedad de determinismo para → y probarla por inducción sobre la derivación.

# b. Decimos que un comando c falla desde n si no existe m tal que ⟨c, n⟩ →* ⟨nop, m⟩. Mostrar que add 1 ; sub 3 falla desde 0. Dar los árboles de derivación de los pasos que use.

a.
Propiedad de determinismo: si ⟨a, x⟩ -> ⟨a', x'⟩ y ⟨a, x⟩ -> ⟨a'', x''⟩, entonces ⟨a', x'⟩ = ⟨a'', x''⟩, o sea, a' = a'' y x' = x''.
Hacemos inducción sobre la derivación ⟨a, x⟩ -> ⟨a', x'⟩. Si la última regla aplicada fue:
* ADD
⟨a, x⟩ = ⟨add k, n⟩
⟨a', x'⟩ = ⟨nop, n+k⟩
En la derivación de ⟨a, x⟩ -> ⟨a'', x''⟩, la última regla aplicada debe ser ADD también ya que es la única en la que a = add k. Tenemos entonces que:
⟨a'', x''⟩ = ⟨nop, n+k⟩
Como nop = nop y n+k = n+k, concluímos que ⟨a', x'⟩ = ⟨a'', x''⟩. //
* SUB
Análogo a ADD. Luego ⟨a', x'⟩ = ⟨a'', x''⟩. //
* IFZ-T
⟨a, x⟩ = ⟨ifz c1 c2, 0⟩
⟨a', x'⟩ = ⟨c1, 0⟩
En la derivación de ⟨a, x⟩ -> ⟨a'', x''⟩, la última regla aplicada puede ser IFZ-T o IFZ-F.
Si fuera IFZ-F, por la forma de x, 0 = n+1. La única forma de que eso valga es que n = -1, pero n es un natural. Contradicción. Por ende, la última regla debe ser IFZ-T. Luego:
⟨a'', x''⟩ = ⟨c1, 0⟩
Como c1 = c1 y 0 = 0, ⟨a', x'⟩ = ⟨a'', x''⟩. //
* IFZ-F
Análogo a IFZ-T, con la misma idea para descartar en este caso IFZ-T.
Luego, ⟨a', x'⟩ = ⟨a'', x''⟩. //
* NOP
⟨a, x⟩ = ⟨nop ; c, n⟩
⟨a', x'⟩ = ⟨c, n⟩
En la derivación de ⟨a, x⟩ -> ⟨a'', x''⟩, la última regla puede ser NOP o SEQ.
Si fuera SEQ, por premisa, se requeriría que ⟨nop, n⟩ -> ⟨c1', n'⟩. Sin embargo, no hay regla para que nop de un paso. Contradicción. Por ende, la última regla debe ser NOP. Luego:
⟨a'', x''⟩ = ⟨c, n⟩
Como c = c y n = n, ⟨a', x'⟩ = ⟨a'', x''⟩. //
* SEQ
⟨c1, n⟩ -> ⟨c1', n'⟩
⟨a, x⟩ = ⟨c1 ; c2, n⟩
⟨a', x'⟩ = ⟨c1' ; c2, n'⟩
En la derivación de ⟨a, x⟩ -> ⟨a'', x''⟩, la última regla puede ser SEQ o NOP.
Si fuera NOP, sería c1 = nop, y por la premisa de derivación, ⟨nop, n⟩ daría un paso, y no hay regla para que eso suceda. Contradicción. Por ende, la última regla debe ser SEQ. Luego:
⟨c1, n⟩ -> ⟨c1'', n''⟩ 
⟨a'', x''⟩ = ⟨c1'' ; c2, n''⟩
Por HI, tenemos que ⟨c1', n'⟩ = ⟨c1'', n''⟩, por lo que c1' = c1'' y n' = n''.
Como c1' = c1'', c2 = c2 y n' = n'', ⟨a', x'⟩ = ⟨a'', x''⟩. //

Por principio de inducción sobre derivación, la propiedad vale. //

b.
(Árboles resueltos en la imágen)
⟨add 1; sub 3, 0⟩ -> ⟨nop ; sub 3, 0+1⟩ -> ⟨sub 3, 0+1⟩

Como -> es determinista, desde cada configuración hay a lo sumo un paso posible, por lo que la secuencia anterior es la única que puede seguirse desde ⟨add 1 ; sub 3, 0⟩.

Veamos que ⟨sub 3, 0+1⟩ no puede dar un paso:
Por la forma de la configuración, la única regla que aplica es SUB, ya que ninguna de las otras reglas tiene esa forma. ADD tendría como instrucción add, las reglas IFZ tendrían una instrucción de la forma ifz c1 c2, y las reglas NOP y SEQ de la forma c1 ; c2.
Centrándonos en la regla SUB, es de la forma ⟨sub k, n+k⟩ → ⟨nop, n⟩. Comparándolo con lo que tenemos, vemos que k = 3, por lo que 1 = n + 3, o sea, n = -2. Contradicción.

Entonces, la secuencia termina de la forma ⟨sub 3, 0+1⟩ y no puede avanzar. Luego, como ⟨sub 3, 0+1⟩ no es de la forma ⟨nop, m⟩, no existe valor m tal que ⟨add 1; sub 3, 0⟩ ->* ⟨nop, m⟩, y el término falla desde 0.