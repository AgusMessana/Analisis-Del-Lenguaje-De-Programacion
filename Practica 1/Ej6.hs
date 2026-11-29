import Control.Applicative hiding (many)
import Parsing

data Tipobase = Num Int | Car Char deriving (Show)

type Lista = [Tipobase]

{-
list := '[' listSC ']' | '['']'
listSC := base (',' listSC | e)
base := n | "'" car "'"
car := cualquier carácter
-}

list :: Parser Lista
list = do
  symbol "["
  xs <- sepBy base (symbol ",")
  symbol "]"
  return xs

base :: Parser Tipobase
base =
  do
    n <- integer
    return (Num n)
    <|> do
      symbol "'"
      c <- item
      symbol "'"
      return (Car c)