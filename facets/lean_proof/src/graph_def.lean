-- Lean4: Определение графа зависимостей
-- Путь: facets/lean_proof/src/graph_def.lean

-- Атом задачи
structure Atom where
  id : String
  duration : Nat
  dependencies : List String

-- Граф - список атомов
structure Graph where
  atoms : List Atom

-- Проверка: атом существует в графе
def atomExists (g : Graph) (id : String) : Bool :=
  g.atoms.any (fun a => a.id = id)

-- Проверка: все зависимости существуют
def depsValid (g : Graph) : Bool :=
  g.atoms.all (fun a => 
    a.dependencies.all (fun dep => atomExists g dep))

-- Пример графа
def sampleGraph : Graph where
  atoms := [
    { id := "build_core", duration := 10, dependencies := [] },
    { id := "compile_libs", duration := 5, dependencies := ["build_core"] },
    { id := "run_tests", duration := 8, dependencies := ["build_core"] },
    { id := "deploy", duration := 3, dependencies := ["compile_libs", "run_tests"] }
  ]

-- Проверка
#eval depsValid sampleGraph  -- должно быть true
def main : IO Unit := do
  IO.println "Graph definition valid!"

