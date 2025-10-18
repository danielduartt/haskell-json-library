module SimpleJSON
    (
      JValue(..)
    , getString
    , getNumber
    , getBool
    , getObject
    , getArray
    , isNull
    , renderJValue
    , putJValue
    , prettyJValue
    ) where

import Prelude hiding ((<>))
import Prettify

-- Definição do Tipo de Dado
data JValue = JString String
            | JNumber Double
            | JBool Bool
            | JNull
            | JObject [(String, JValue)]
            | JArray [JValue]
              deriving (Eq, Ord, Show)

-- Funções para Pretty Printing
string :: String -> Doc
string s = text ("\"" ++ s ++ "\"")

prettyJValue :: JValue -> Doc
prettyJValue (JString s)   = string s
prettyJValue (JNumber n)   = double n
prettyJValue (JBool True)  = text "true"
prettyJValue (JBool False) = text "false"
prettyJValue JNull         = text "null"
prettyJValue (JArray ary)  = series '[' ']' prettyJValue ary
prettyJValue (JObject obj) = series '{' '}' field obj
    where field (name, val) = string name <> text ": " <> prettyJValue val

series :: Char -> Char -> (a -> Doc) -> [a] -> Doc
series open close item xs =
    group (
        char open <>
        nest 4 (
            line <>
            vcat (punctuate (char ',') (map item xs))
        ) <>
        line <>
        char close
    )

vcat :: [Doc] -> Doc
vcat = foldr (\d acc -> d <> line <> acc) empty

punctuate :: Doc -> [Doc] -> [Doc]
punctuate _ [] = []
punctuate _ [d] = [d]
punctuate p (d:ds) = (d <> p) : punctuate p ds

-- Funções gets
getString :: JValue -> Maybe String
getString (JString s) = Just s
getString _ = Nothing

getNumber :: JValue -> Maybe Double
getNumber (JNumber n) = Just n
getNumber _ = Nothing

getBool :: JValue -> Maybe Bool
getBool (JBool b) = Just b
getBool _ = Nothing

getObject :: JValue -> Maybe [(String, JValue)]
getObject (JObject obj) = Just obj
getObject _ = Nothing

getArray :: JValue -> Maybe [JValue]
getArray (JArray arr) = Just arr
getArray _ = Nothing

isNull :: JValue -> Bool
isNull JNull = True
isNull _ = False

-- Função de Renderização Compacta (Pura)
renderJValue :: JValue -> String
renderJValue = compact . prettyJValue

-- Função de Impressão (Impura)
putJValue :: JValue -> IO ()
putJValue v = putStrLn (renderJValue v)

