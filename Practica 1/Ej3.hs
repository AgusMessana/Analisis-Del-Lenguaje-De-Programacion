import Control.Applicative hiding (many)
import Parsing

transfromador :: Parser a -> Parser a
transfromador p =
  ( do
      symbol "("
      ret <- p
      symbol ")"
      return ret
  )
    <|> p