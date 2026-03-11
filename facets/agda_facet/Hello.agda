module Hello where
open import Agda.Builtin.String
open import Agda.Builtin.Nat
record Atom : Set where
  field
    id : String
    duration : Nat
buildCore : Atom
buildCore = record { id = "build_core"; duration = 10 }
