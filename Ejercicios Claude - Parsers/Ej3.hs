import Control.Applicative hiding (many)
import Parsing

{-
Gramática: sintaxis del λ-cálculo

t ::= x | t t | '\' x '.' t | '(' t ')'

Convenciones:
- La aplicación asocia a izquierda: f a b es (f a) b.
- La λ se extiende lo más a la derecha posible: \x. f x es \x. (f x).

data Term = Var String | App Term Term | Lam String Term

a) Dar una gramática no ambigua, sin recursión a izquierda.
b) Definir parser :: Parser Term. Para las variables podés usar identifier de Parsing.lhs.

Ejemplo: "\x. f x y" tiene que dar Lam "x" (App (App (Var "f") (Var "x")) (Var "y")).
-}

data Term = Var String | App Term Term | Lam String Term deriving (Show)

{-
Gramática
1° variable
2° paréntesis
3° aplicación
4° abstracción

abstr ::= "\" var "." abstr | apl
apl ::= atom apl'
apl' ::= ε | atom apl'
atom ::= "(" abstr ")" | var
var ::= nombre de variable

A ::= Aα | β => A = β A'
                A' = ε | α A'
-}

parser :: Parser Term
parser = abstr

abstr :: Parser Term
abstr =
  do
    symbol "\\"
    x <- identifier
    symbol "."
    ab <- abstr
    return (Lam x ab)
    <|> do
      ap <- apl
      return ap

apl :: Parser Term
apl = do
  at <- atom
  apl' at

apl' :: Term -> Parser Term
apl' acc =
  do
    at <- atom
    apl' (App acc at)
    <|> return acc

atom :: Parser Term
atom =
  do
    symbol "("
    ab <- abstr
    symbol ")"
    return ab
    <|> do
      v <- var
      return v

var :: Parser Term
var = do
  v <- identifier
  return (Var v)

parseAll :: Parser a -> String -> [(a, String)]
parseAll p s = [(r, "") | (r, "") <- parse p s]