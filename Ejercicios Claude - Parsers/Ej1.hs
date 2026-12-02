import Control.Applicative hiding (many)
import Parsing

{-
Dado un lenguaje de expresiones booleanas con la siguiente sintaxis concreta:

t ::= 'true' | 'false' | 'not' t | t 'and' t | t 'or' t | t '=>' t | '(' t ')'

donde not tiene más precedencia que and, and más que or, y or más que =>. Además, => asocia a derecha: a => b => c es a => (b => c). Y dado el tipo:

data BExp = T | F | Not BExp | And BExp BExp | Or BExp BExp | Imp BExp BExp

a) Dar una gramática no ambigua que refleje las precedencias y la asociatividad.
b) Definir un parser parser :: Parser BExp.
-}

data BExp = T | F | Not BExp | And BExp BExp | Or BExp BExp | Imp BExp BExp deriving (Show)

{-
Gramática

Precedencia:
1° = T | F
2° = Paréntesis
3° = Not
4° = And
5° = Or
6° = =>

Como la implicancia asocia a derecha y la conjunción y disyunción son asociativos, hacemos recursión a derecha
impli ::= disy ("=>" impli | e)
disy ::= conj ("or" disy | e)
conj ::= neg ("and" conj | e)
neg ::= "not" neg | atom
atom ::= "(" impli ")" | val
val ::= "true" | "false"
-}

parser :: Parser BExp
parser = impli

impli :: Parser BExp
impli = do
  d <- disy
  do
    symbol "=>"
    i <- impli
    return (Imp d i)
    <|> return d

disy :: Parser BExp
disy = do
  c <- conj
  do
    symbol "or"
    d <- disy
    return (Or c d)
    <|> return c

conj :: Parser BExp
conj = do
  n <- neg
  do
    symbol "and"
    c <- conj
    return (And n c)
    <|> return n

neg :: Parser BExp
neg =
  do
    symbol "not"
    n <- neg
    return (Not n)
    <|> do
      a <- atom
      return a

atom :: Parser BExp
atom =
  do
    symbol "("
    i <- impli
    symbol ")"
    return i
    <|> do
      v <- val
      return v

val :: Parser BExp
val =
  do
    symbol "true"
    return T
    <|> do
      symbol "false"
      return F