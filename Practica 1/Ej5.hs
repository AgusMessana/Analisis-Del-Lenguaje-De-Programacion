import Control.Applicative hiding (many)
import Parsing

data Basetype = DInt | DChar | DFloat deriving (Show)

type Hasktype = [Basetype]

{-
cade := base ("->" cade | e)
base := "Int" | "Char" | "Float"
-}
cade :: Parser Hasktype
cade = do
  xs <- sepBy1 base (symbol "->")
  return xs

cade' :: Parser Hasktype
cade' = do
  b <- base
  do
    symbol "->"
    c <- cade'
    return (b : c)
    <|> return [b]

base :: Parser Basetype
base =
  do
    symbol "Int"
    return DInt
    <|> do
      symbol "Char"
      return DChar
    <|> do
      symbol "Float"
      return DFloat