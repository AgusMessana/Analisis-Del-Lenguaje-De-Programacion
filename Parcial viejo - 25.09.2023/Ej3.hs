import Control.Applicative hiding (many)
import Parsing

{-
Una manera alternativa de representar árboles generales es mediante una cadena de caracteres, según se explica a continuación:

  * Si el árbol es un nodo con el valor v y sin hijos, lo podemos representar como (N v);
  * Si el árbol es un nodo con el valor v y con n hijos cuyas representaciones son t₁, ..., tₙ (de izquierda a derecha), lo representamos como (N v t₁ ... tₙ).

Por ejemplo, el árbol con raíz 2, cuyos hijos son 1 (con hijos 5 y 3), 9 (sin hijos) y 4 (con hijo 7), lo podemos representar con la cadena:

"(N 2 (N 1 (N 5) (N 3)) (N 9) (N 4 (N 7)))"

Escribir un parser tree :: Parser (GenTree Int) para árboles generales de valores enteros no negativos, donde el tipo GenTree se define de la siguiente manera:

data GenTree a = N a [GenTree a]

Por ejemplo, el resultado de aplicar el parser sobre la cadena "(N 2 (N 1 (N 5) (N 3)) (N 9) (N 4 (N 7)))" debe ser:

N 2 [N 1 [N 5 [], N 3 []], N 9 [], N 4 [N 7 []]]
-}

data GenTree a = N a [GenTree a] deriving (Show)

{-
Gramática
arbol ::= "(" "N" d hijo ")"
hijo ::= arbol hijo | ε
d ::= cualquier entero no negativo
-}

tree :: Parser (GenTree Int)
tree = arbol

arbol :: Parser (GenTree Int)
arbol = do
  symbol "("
  symbol "N"
  d <- natural
  h <- hijo
  symbol ")"
  return (N d h)

hijo :: Parser [GenTree Int]
hijo =
  do
    a <- arbol
    h <- hijo
    return (a : h)
    <|> return []

hijo :: Parser [GenTree Int]
hijo = many arbol