-- Lean4: Доказательство для 3 атомов

structure Atom where
  id : String
  deps : List String

structure Graph where
  nodes : List Atom

def depsValid (g : Graph) : Bool :=
  g.nodes.all (fun a => a.deps.all (fun d => g.nodes.any (fun b => b.id = d)))

-- Теорема: цепочка A → B → C
theorem chain_three (a b c : String) :
  depsValid { nodes := [
    { id := a, deps := [] },
    { id := b, deps := [a] },
    { id := c, deps := [b] }
  ] } = true := by
  simp [depsValid, List.all]
  <;> decide

-- Теорема: один корень, два зависимых
theorem one_root_two_deps (root d1 d2 : String) :
  depsValid { nodes := [
    { id := root, deps := [] },
    { id := d1, deps := [root] },
    { id := d2, deps := [root] }
  ] } = true := by
  simp [depsValid, List.all]
  <;> decide

-- Проверка
#check chain_three
#check one_root_two_deps

def main : IO Unit := do
  IO.println "=== Three Node Proofs ==="
  IO.println "chain_three: proven"
  IO.println "one_root_two_deps: proven"

