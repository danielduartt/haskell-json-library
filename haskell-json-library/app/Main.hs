
-- Bibliotecas
import SimpleJSON
import Prettify

meuDocumento :: JValue
meuDocumento = JObject [
    ("nome", JString "Daniel Duarte"),
    ("idade", JNumber 23),
    ("programador", JBool True),
    ("linguagens", JArray [
        JString "Haskell",
        JString "JavaScript",
        JString "Python"
    ]),
    ("contato", JNull)
  ]

-- Função principal do programa
main :: IO ()
main = do
  putStrLn "--- Teste da Biblioteca SimpleJSON ---"
  
  putStrLn "\n--- Saída Compacta ---"
  putJValue meuDocumento
  
  putStrLn "\n--- Saída Estilizada ---"
  putStrLn (pretty 40 (prettyJValue meuDocumento))
    
  putStrLn "\n--- Fim do Teste ---"