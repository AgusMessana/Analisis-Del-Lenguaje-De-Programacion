import Control.Applicative hiding (many)
import Parsing

{-
expr   → expr ('+' term | '-' term) | term
term   → term ('*' factor | '/' factor) | factor
factor → digit | '(' expr ')'
digit  → '0' | '1' | ... | '9'

A → Aα | β ⟹ A  → β A'
              A' → ε | α A'
-}

data Expr = Num Int | BinOp Op Expr Expr

data Op = Add | Mul | Min | Div

{-
Nueva gramática
expr -> term expr'
expr' -> e | ('+' term | '-' term) expr'
term -> factor term'
term' -> e | ('*' factor | '/' factor) term'
factor → digit | '(' expr ')'
digit -> '0' | '1' | ... | '9'
-}

expr :: Parser Expr
expr = do
  t <- term
  expr' t

expr' :: Expr -> Parser Expr
expr' acc =
  do
    symbol "+"
    t <- term
    expr' (BinOp Add acc t)
    <|> do
      symbol "-"
      t <- term
      expr' (BinOp Min acc t)
    <|> return acc

term :: Parser Expr
term = do
  f <- factor
  term' f

term' :: Expr -> Parser Expr
term' acc =
  do
    symbol "*"
    f <- factor
    term' (BinOp Mul acc f)
    <|> do
      symbol "/"
      f <- factor
      term' (BinOp Div acc f)
    <|> return acc

factor :: Parser Expr
factor =
  do
    d <- digito
    return d
    <|> do
      symbol "("
      e <- expr
      symbol ")"
      return e

digito :: Parser Expr
digito = do
  n <- token digit
  return (Num (read [n]))