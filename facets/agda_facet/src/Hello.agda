-- Agda: PolyAtom Core Facet
-- Путь: facets/agda_facet/src/Hello.agda

module Hello where

open import IO
open import Data.String
open import Data.Nat

record Atom : Set where
  field
    id : String
    duration : ℕ

buildCore : Atom
buildCore = record { id = "build_core"; duration = 10 }

main : IO ⊤
main = record { run = λ _ → putStrLn "=== PolyAtom Core: Agda Facet ===" >>
                              putStrLn "Hello from Agda!" >>
                              return tt }
