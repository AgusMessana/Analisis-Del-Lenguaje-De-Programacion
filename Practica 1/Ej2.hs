import Control.Applicative hiding (many)
import Parsing

{-
expr ::= term ('+' expr | '-' expr | ε)
term ::= atom ('*' term | '/' term | ε)
atom ::= '(' expr ')' | n
-}

expr :: Parser Int
expr = do
  t <- term
  do
    symbol "+"
    e <- expr
    return (t + e)
    <|> do
      symbol "-"
      e <- expr
      return (t - e)
    <|> return t

term :: Parser Int
term = do
  f <- factor
  do
    symbol "*"
    t <- term
    return (f * t)
    <|> do
      symbol "/"
      t <- term
      return (f `div` t)
    <|> return f

factor :: Parser Int
factor =
  do
    symbol "("
    e <- expr
    symbol ")"
    return e
    <|> natural

eval :: String -> Int
eval xs = fst (head (parse expr xs))