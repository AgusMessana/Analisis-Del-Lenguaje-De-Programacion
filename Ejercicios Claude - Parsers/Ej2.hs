import Control.Applicative hiding (many)
import Parsing

{-
Ejercicio. Dada la siguiente gramática, donde ! es el factorial (posfijo):

exp  ::= exp '-' term | term
term ::= term '!' | atom
atom ::= n | '(' exp ')'

y el tipo:
data E = Num Int | Sub E E | Fact E

a) Transformar la gramática para eliminar la recursión a izquierda.
b) Definir un parser parser :: Parser E para la gramática transformada.

Por ejemplo, "5 - 2 - 1" tiene que dar Sub (Sub (Num 5) (Num 2)) (Num 1), y "3!!" tiene que dar Fact (Fact (Num 3)).
-}

data E = Num Int | Sub E E | Fact E

{-
Gramática sin recursión a izquierda
exp ::= term exp'
exp' ::= ε | ('-' term) exp'
term ::= atom term'
term' ::= ε | '!' term'
atom ::= n | '(' exp ')'

A -> A α | β => A -> β A'
                A'-> ε | α A'
-}

parser :: Parser E
parser = expr

expr :: Parser E
expr = do
  t <- term
  expr' t

expr' :: E -> Parser E
expr' acc =
  do
    symbol "-"
    t <- term
    expr' (Sub acc t)
    <|> return acc

term :: Parser E
term = do
  a <- atom
  term' a

term' :: E -> Parser E
term' acc =
  do
    symbol "!"
    term' (Fact acc)
    <|> return acc

atom :: Parser E
atom =
  do
    symbol "("
    e <- expr
    symbol ")"
    return e
    <|> do
      n <- integer
      return (Num n)