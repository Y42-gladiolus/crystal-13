-- Lean4: Доказательство для 2 атомов

structure Atom where
  id : String
  deps : List String

structure Graph where
  nodes : List Atom

def depsValid (g : Graph) : Bool :=
  g.nodes.all (fun a => a.deps.all (fun d => g.nodes.any (fun b => b.id = d)))

-- Теорема: 2 атома, второй зависит от первого
theorem two_nodes_valid (a b : String) :
  depsValid { nodes := [
    { id := a, deps := [] },
    { id := b, deps := [a] }
  ] } = true := by
  simp [depsValid, List.all]
  <;> decide

-- Теорема: 2 атома, оба без зависимостей
theorem two_independent (a b : String) :
  depsValid { nodes := [
    { id := a, deps := [] },
    { id := b, deps := [] }
  ] } = true := by
  simp [depsValid, List.all]
  <;> decide

-- Проверка
#check two_nodes_valid
#check two_independent

def main : IO Unit := do
  IO.println "=== Two Node Proofs ==="
  IO.println "two_nodes_valid: proven"
  IO.println "two_independent: proven"
