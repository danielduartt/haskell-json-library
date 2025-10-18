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
    ) where

import Data.List (intercalate)

-- Aqui vou iniciar criando um tipo algébrico Jvalue que vai representar o valor do Json
-- Como ele pode ser um tipo OU outro, então vamos usar o  '|' 

data JValue = JString String
            | JNumber Double
            | JBool Bool
            | JNull
            | JObject [(String, JValue)]
            | JArray [JValue]
              deriving (Eq, Ord, Show)

--Funções Auxiliares 
renderObj :: (String, JValue) -> String 
renderObj (key, value) = "\""  ++ key ++ "\":" ++ renderJValue value

-- Funções Acessoras
-- Agora vou focar nas funções usando Patter Maching (acho que é assim que se escreve kk) para "pegar" e verificar os dados 
-- 1. Função isNull
isNull :: JValue -> Bool 
isNull JNull = True 
isNull _ = False  

-- 2. Função getString 
getString :: JValue -> Maybe String
getString (JString s) = Just s 
getString _ = Nothing 

--3. Função getNumber
getNumber :: JValue -> Maybe Double 
getNumber (JNumber n) = Just n 
getNumber _ = Nothing

--4. Função getBool 
getBool :: JValue -> Maybe Bool 
getBool (JBool b) = Just b 
getBool _ = Nothing

--5. Função getObject 
getObject :: JValue -> Maybe [(String, JValue)]
getObject (JObject obj) = Just obj
getObject _ = Nothing

--6. Função getArray 
getArray :: JValue -> Maybe [JValue]
getArray (JArray arr) = Just arr
getArray _ = Nothing


-- Renderizando Cada data dado no Json 

renderJValue :: JValue -> String 
renderJValue (JString s) = "\"" ++ s ++ "\""
renderJValue (JNumber n) = show n 
renderJValue (JBool True) = "true"  
renderJValue (JBool False) = "false" 
renderJValue JNull = "null" 
renderJValue (JArray arr) = 
    let 
        valueToString = map renderJValue arr 
        juntandoValues = intercalate "," valueToString
    in 
        "[" ++ juntandoValues ++ "]" 
renderJValue (JObject obj) = 
    let 
        valueToString = map renderObj obj 
        juntandoValues = intercalate  "," valueToString
    in 
        "{" ++ juntandoValues ++ "}"


-- Código Impuro
putJValue :: JValue -> IO ()  -- nesse caso é impura pois irá interagir com o mundo externo (já que ela irá ler a entrada pelo teclado.... )
putJValue v = putStrLn (renderJValue v)