module Prettify
    (
      Doc
    , char
    , text
    , double
    , (<>)
    , hcat
    , fsep
    , pretty
    ) where

data Doc = Empty
         | Char Char
         | Text String
         | Line
         | Concat Doc Doc
         | Union Doc Doc
           deriving (Show, Eq)

-- Funções Construtoras Básicas
Empty :: Doc
empty :: Doc
empty = Empty

char :: Char -> Doc
char = Char

text :: String -> Doc
text "" = Empty
text s  = Text s

double :: Double -> Doc
double d = text (show d)

-- Função para quebra de linha
line :: Doc
line = Line

-- Operador para concatenar dois documentos.
(<>) :: Doc -> Doc -> Doc
Empty <> y = y
x <> Empty = x
x <> y = x `Concat` y

-- Junta uma lista de documentos horizontalmente.
hcat :: [Doc] -> Doc
hcat = foldr (<>) empty

-- "Fill-in" separator: junta documentos com um espaço,
fsep :: [Doc] -> Doc
fsep = foldr (</>) empty

(</>) :: Doc -> Doc -> Doc
x </> y = x <> softline <> y

softline :: Doc
softline = group line

group :: Doc -> Doc
group x = flatten x `Union` x

flatten :: Doc -> Doc
flatten (x `Concat` y) = flatten x `Concat` flatten y
flatten Line           = Char ' '
flatten (x `Union` _)  = flatten x
flatten other          = other

-- Função principal que renderiza um Doc para uma String.
pretty :: Int -> Doc -> String
pretty width x = best 0 [x]
    where best col (d:ds) =
            case d of
                Empty        -> best col ds
                Char c       -> c : best (col + 1) ds
                Text s       -> s ++ best (col + length s) ds
                Line         -> '\n' : best 0 ds
                a `Concat` b -> best col (a:b:ds)
                a `Union` b  -> nicest col (best col (a:ds)) (best col (b:ds))
          best _ _ = ""

          nicest col a b | (width - least) < 0 = b
                         | otherwise           = a
            where least = min width col

