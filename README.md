# Biblioteca JSON em Haskell

Implementação de uma biblioteca para manipulação de dados JSON em Haskell, desenvolvida como parte da disciplina de Programação Funcional. O projeto foca no uso de Tipos de Dados Algébricos (ADTs) para representar JSON e na separação entre código puro (cálculo) e impuro (E/S, como impressão no terminal).

Baseado no Capítulo 5 do livro “Real World Haskell”.

---

## 👥 Integrantes

- Daniel Nunes Duarte 
- Tiago de Lima Batista
- Kaua Ferreira Galeno

---

## ✨ Funcionalidades

- Representação de Tipos JSON: ADT `JValue` para strings, números, booleanos, nulos, arrays e objetos.
- Acessores Seguros: Funções como `getString`, `getNumber`, etc., usando `Maybe` para evitar erros de tipo.
- Renderização Compacta: Converte `JValue` para `String` JSON válida em uma única linha.
- Impressão Formatada (Pretty Printing): Gera `String` legível com indentação e quebras de linha.

---

## 🧠 Conceitos e Arquitetura

- ADTs para segurança de tipos e modelagem clara do domínio (`JValue`, `Doc`).
- Separação puro/impuro:
  - Puro: conversões, construção e formatação de documentos (`Doc`, `pretty`, `compact`, `prettyJValue`).
  - Impuro: funções de impressão no terminal (`putJValue`).
- Módulos principais:
  - `src/SimpleJSON.hs` — definição de `JValue`, acessores e conversores.
  - `src/Prettify.hs` — combinadores de documentos e renderização (`compact`, `pretty`).

---

## 🗂️ Estrutura do Projeto

```
haskell-json-library/
├─ app/
│  └─ Main.hs
├─ src/
│  ├─ SimpleJSON.hs
│  └─ Prettify.hs
├─ package.yaml
├─ stack.yaml
└─ README.md
```

---

## 🚀 Como Executar

Pré-requisito:
- [Stack](https://docs.haskellstack.org/) instalado.

Comandos (Windows/PowerShell):

```powershell
# Clonar
git clone https://github.com/danielduartt/haskell-json-library.git
cd haskell-json-library

# Construir
stack build

# Executar
stack run
```

O `stack run` executa `app/Main.hs` e demonstra a saída compacta e a saída formatada.
---
