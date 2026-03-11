module Main
data Atom : Type where
  MkAtom : (id : String) -> (duration : Nat) -> Atom
buildCore : Atom
buildCore = MkAtom "build_core" 10
main : IO ()
main = do
  putStrLn "=== PolyAtom Core: Idris2 Facet ==="
  putStrLn "Hello from Idris2!"
  putStrLn "Atom: build_core (10ms)"
