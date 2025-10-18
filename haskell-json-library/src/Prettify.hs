module Prettify
    (
      Doc
    , char
    , text
    , double
    , (<>)
    , hcat
    , fsep
    , (</>)
    , empty
    , line
    , nest
    , group
    , pretty
    , compact
    ) where

import Prelude hiding ((<>)) -- "esconder" o operador <> (para as versões mais novas do haskell)

data Doc = Empty
         | Char Char
         | Text String
         | Line
         | Concat Doc Doc
         | Union Doc Doc
           deriving (Show, Eq)

-- 1. Um documento vazio.
empty :: Doc
empty = Empty

-- 2. Cria um documento a partir de um único caractere.
char :: Char -> Doc
char = Char

-- 3. Cria um documento a partir de uma string.
text :: String -> Doc
text "" = Empty
text s  = Text s

-- 4. Cria um documento a partir de um Double.
double :: Double -> Doc
double d = text (show d)

-- 5. Uma quebra de linha.
line :: Doc
line = Line

-- 6. Adiciona indentação a um documento (implementação simplificada).
nest :: Int -> Doc -> Doc
nest n x = text (replicate n ' ') <> x

-- 7. Operador para concatenar dois documentos.
(<>) :: Doc -> Doc -> Doc
Empty <> y = y
x <> Empty = x
x <> y = x `Concat` y

-- 8. Junta uma lista de documentos horizontalmente.
hcat :: [Doc] -> Doc
hcat = foldr (<>) empty

-- mas quebra a linha se não couber.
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

-- finalemente A função principal
pretty :: Int -> Doc -> String
pretty width x = best 0 0 [x]
    where best col indent (d:ds) =
            case d of
                Empty        -> best col indent ds
                Char c       -> c : best (col + 1) indent ds
                Text s       -> s ++ best (col + length s) indent ds
                Line         -> '\n' : replicate indent ' ' ++ best indent indent ds
                a `Concat` b -> best col indent (a:b:ds)
                a `Union` b  -> nicest col indent (best col indent (a:ds)) (best col indent (b:ds))
          best _ _ _ = ""

          nicest col _indent a b 
            | fits (width - col) a = a
            | otherwise            = b

          fits :: Int -> String -> Bool
          fits w _ | w < 0 = False
          fits _ ""        = True
          fits _ ('\n':_)  = True
          fits w (_:s)     = fits (w - 1) s

-- tudo em uma linha, sem espaços extras
compact :: Doc -> String
compact x = transform [x]
    where transform [] = ""
          transform (d:ds) =
            case d of
                Empty        -> transform ds
                Char c       -> c : transform ds
                Text s       -> s ++ transform ds
                Line         -> transform ds  -- Remove quebras de linha
                a `Concat` b -> transform (a:b:ds)
                a `Union` _  -> transform (flatten a:ds)  

