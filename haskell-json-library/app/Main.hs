module Main (main) where
import SimpleJSON 

meuDocumento :: JValue
meuDocumento = JObject [
    ("nome", JString "Daniel"),
    ("idade", JNumber 23),
    ("programador", JBool True),
    ("linguagens", JArray [
        JString "Haskell",
        JString "JavaScript",
        JString "Python"
    ]),
    ("contato", JNull)
  ]

main :: IO ()
main = do
  putStrLn "--- Teste da Biblioteca SimpleJSON ---"
  putStrLn "\nA renderizar o seguinte documento de exemplo:"
  putJValue meuDocumento
  putStrLn "\n\n--- Fim do Teste ---"

