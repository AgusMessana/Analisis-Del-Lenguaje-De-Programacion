Si t -> t' y t -> t'', entonces t' = t''

Hacemos inducción sobre t -> t'. Si la última regla aplicada fue:
* E-IfTrue
t = if true then t2 else t3, y t' = t2.
En la derivación de t -> t'', la última regla no puede ser E-IfFalse porque t1 debe ser false, y en este caso es true.
Tampoco puede ser E-If porque se pide que true de un paso, y no hay regla que indique que eso pueda pasar.
Luego, la única regla posible es E-IfTrue, por lo que t'' = t2.
Finalmente, t' = t''. //

* E-IfFalse
Análogo a E-IfTrue. t' = t''. //

* E-If
t1 -> t1'
t = if t1 then t2 else t3
t' = if t1' then t2 else t3
En la derivación de t -> t'', la última regla no puede ser E-IfTrue ni E-IfFalse porque implicaría que t1 sea true o false, y ninguna regla tiene en valor a la izquierda.
Luego, la única regla posible es E-If. Por lo qué:
t1 -> t1''
t'' = if t1'' then t2 esle t3
Por HI, tenemos que como t1 -> t1' y t1 -> t1'' son subderivaciones, t1' = t1''.
Finalmente, t' = if t1' then t2 else t3 = if t1'' then t2 else t3 = t''. //

Por principio de inducción, t' = t''. //