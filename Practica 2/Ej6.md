Si t está en forma normal, entonces t es un valor.

Si t está en forma normal, es porque no existe ningún t' tal que t -> t'. Hacemos inducción sobre t.
Según las reglas de B, las formas dan un paso:
* Para t = if true then t2 else t3, por regla E-IfTrue, t -> t2.
* Para t = if false then t2 else t3, por regla E-IfFalse, t -> t3.
* Para t = if t1 then t2 else t3, hacemos inducción:
  * Si t1 = true o t1 = false, ya lo vimos en los casos anteriores.
  * Si t1 no es un valor, sabemos que t1 es un subtérmino de t, así que le podemos aplicar HI. Por HI, si t1 está en forma normal, t1 es un valor. Por contrarecíproca, si t1 no es un valor, t1 no está en forma normal, por lo qué t1 -> t1'. Por regla E-If, t -> if t1' then t2 else t3.
Por otro lado, tenemos que: 
* t = true no tiene regla para hacerlo dar un paso.
* t = false tampoco tiene regla para hacerlo dar un paso.

Finalmente, si t está en forma normal, t debe ser un valor. //