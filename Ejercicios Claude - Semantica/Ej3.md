# Determinismo con configuraciones
Comandos sobre un contador n ∈ ℕ:

c ::= skip | inc | dec | c ; c

Semántica small-step, → ⊆ (c × ℕ) × (c × ℕ):

  ──────────────────────── (INC)
  ⟨inc, n⟩ → ⟨skip, n+1⟩

  ──────────────────────── (DEC)
  ⟨dec, n+1⟩ → ⟨skip, n⟩

  ──────────────────────── (SKIP)
  ⟨skip ; c, n⟩ → ⟨c, n⟩

        ⟨c₁, n⟩ → ⟨c₁', n'⟩
  ─────────────────────────────── (SEQ)
  ⟨c₁ ; c₂, n⟩ → ⟨c₁' ; c₂, n'⟩

Enunciar la propiedad de determinismo para → y probarla por inducción sobre la derivación de ⟨c, n⟩ → ⟨c', n'⟩.

Propiedad de determinismo: si ⟨c, n⟩ -> ⟨c', n'⟩ y ⟨c, n⟩ -> ⟨c'', n''⟩ entonces ⟨c', n'⟩ = ⟨c'', n''⟩, o sea, c' = c'' y n' = n''
La demostramos por inducción sobre ⟨c, n⟩ -> ⟨c', n'⟩. Si la última regla aplicada fue:
* INC
⟨c, n⟩ = ⟨inc, n⟩
⟨c', n'⟩ = ⟨skip, n+1⟩
En la derivación de ⟨c, n⟩ -> ⟨c'', n''⟩, la última regla aplicada debe ser INC ya que es la única con c = inc. Luego tenemos:
⟨c'', n''⟩ = ⟨skip, n+1⟩.
Como skip = skip y n+1 = n+1, tenemos que ⟨c', n'⟩ = ⟨c'', n''⟩.//
* DEC
Análogo a INC. Luego ⟨c', n'⟩ = ⟨c'', n''⟩. //
* SKIP
⟨c, n⟩ = ⟨skip; c1, n⟩
⟨c', n'⟩ = ⟨c1, n⟩
En la derivación de ⟨c, n⟩ -> ⟨c'', n''⟩, por la forma de c, la última regla puede ser SKIP o SEQ. No puede ser SEQ, porque su premisa sería ⟨skip, n⟩ -> ⟨c1', n'⟩, y no hay regla que haga dar un paso a skip. Luego la última regla es SKIP, y:
⟨c'', n''⟩ = ⟨c1, n⟩
Como c1 = c1 y n = n, concluímos que ⟨c', n'⟩ = ⟨c'', n''⟩. //
* SEQ
⟨c1, n1⟩ -> ⟨c1', n1'⟩
⟨c, n⟩ = ⟨c1; c2, n1⟩
⟨c', n'⟩ = ⟨c1' ; c2, n1'⟩
En la derivación de ⟨c, n⟩ -> ⟨c'', n''⟩, por la forma de c, la última regla puede ser SKIP o SEQ. No puede ser SKIP, porque requeriría c1 = skip, y por la premisa ⟨c1, n1⟩ -> ⟨c1', n1'⟩ c1 da un paso, mientras que skip no da pasos. Luego la última regla es SEQ, y:
⟨c1, n1⟩ -> ⟨c1'', n1''⟩
⟨c'', n''⟩ = ⟨c1'' ; c2, n1''⟩
Por HI aplicada a ⟨c1, n1⟩ -> ⟨c1', n1'⟩ y ⟨c1, n1⟩ -> ⟨c1'', n1''⟩, c1' = c1'' y n1' = n1''. Luego:
⟨c', n'⟩ = ⟨c1' ; c2, n1'⟩ = ⟨c1'' ; c2, n1''⟩ = ⟨c'', n''⟩. //

Por principio de inducción sobre derivación, la propiedad vale. //