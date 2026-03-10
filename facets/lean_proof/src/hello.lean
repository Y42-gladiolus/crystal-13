-- Lean4 Hello World
-- Путь: facets/lean_proof/src/hello.lean

def greeting : String :=
  "Hello from Lean4!"

def main : IO Unit := do
  IO.println "Lean4 ready!"

#eval greeting
#eval "PolyAtom Core - Lean Proof Facet"
