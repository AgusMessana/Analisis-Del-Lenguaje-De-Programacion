import Control.Applicative hiding (many)
import Parsing

{-
Dado un lenguaje para conjuntos dado por la siguiente sintaxis concreta:
t ::= 'empty' | '(' t ')' | 'ins' n t | t 'U' t | t 'I' t

donde la inserción de elementos tiene más precedencia que la intersección de conjuntos, la cual a su vez tiene más precedencia que la unión; y dado el siguiente tipo de datos para representar conjuntos definidos en Haskell:

data Set = Empty | Ins Int Set | Union Set Set | Inter Set Set

definir un parser parser :: Parser Set para dicho lenguaje.
-}
data Set = Empty | Ins Int Set | Union Set Set | Inter Set Set deriving (Show)

{-
Gramática:
1. Inserción
2. Intersección
3. Unión
4. Paréntesis
5. Vacío

Aprovechando que la unión e intersección son asociativas, hacemos recursión a derecha.
uni ::= inter ('U' uni | e)
inter ::= inser ('I' inter | e)
inser ::= 'ins' d inser | factor
factor ::= '(' uni ')' | 'empty'
d ::= cualquier entero
-}

parser :: Parser Set
parser = uni

uni :: Parser Set
uni = do
  vint <- inter
  do
    symbol "U"
    vuni <- uni
    return (Union vint vuni)
    <|> return vint

inter :: Parser Set
inter = do
  vins <- inser
  do
    symbol "I"
    vint <- inter
    return (Inter vins vint)
    <|> do return vins

inser :: Parser Set
inser =
  do
    symbol "ins"
    d <- integer
    vins <- inser
    return (Ins d vins)
    <|> do
      f <- factor
      return f

factor :: Parser Set
factor =
  do
    symbol "("
    u <- uni
    symbol ")"
    return u
    <|> do
      symbol "empty"
      return Empty