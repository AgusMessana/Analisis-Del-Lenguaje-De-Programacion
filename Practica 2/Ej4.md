              t2 → t2'
──────────────────────────────────────────────── (E-If2)
if t1 then t2 else t3 → if t1 then t2' else t3

              t3 → t3'
──────────────────────────────────────────────── (E-If3)
if t1 then v2 else t3 → if t1 then v2 else t3'

              t1 → t1'
──────────────────────────────────────────────── (E-If1)
if t1 then v2 else v3 → if t1' then v2 else v3

if true then v2 else v3 → v2                      (E-IfTrue)

if false then v2 else v3 → v3                     (E-IfFalse)