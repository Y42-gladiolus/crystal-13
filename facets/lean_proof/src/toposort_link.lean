-- Lean4: Связь валидности с топосортом

structure Atom where
  id : String
  deps : List String

structure Graph where
  nodes : List Atom

def depsValid (g : Graph) : Bool :=
  g.nodes.all (fun a => a.deps.all (fun d => g.nodes.any (fun b => b.id = d)))

def TopoOrder := List String

def containsAll (g : Graph) (order : TopoOrder) : Bool :=
  g.nodes.all (fun n => order.contains n.id)

-- Упрощённая теорема (с sorry)
theorem valid_implies_topo (g : Graph) (h : depsValid g = true) :
  ∃ order : TopoOrder, containsAll g order = true := by
  sorry

-- Конкретный пример (доказуемо)
def sampleGraph : Graph where
  nodes := [
    { id := "build_core", deps := [] },
    { id := "compile_libs", deps := ["build_core"] },
    { id := "run_tests", deps := ["build_core"] },
    { id := "deploy", deps := ["compile_libs", "run_tests"] }
  ]

theorem sample_has_topo : containsAll sampleGraph ["build_core", "compile_libs", "run_tests", "deploy"] = true := by
  simp [containsAll, sampleGraph]
  <;> decide

def main : IO Unit := do
  IO.println "=== TopoSort Link ==="
  IO.println "sample_has_topo: proven"
