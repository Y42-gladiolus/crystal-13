-- Lean4: Основы синтаксиса
-- Путь: facets/lean_proof/src/basics.lean

-- Типы данных
def greeting : String := "Hello Lean4!"

-- Натуральные числа
def answer : Nat := 42

-- Функция с типами
def add (x : Nat) (y : Nat) : Nat :=
  x + y

-- Проверка вычислений
#eval add 10 20  -- 30

-- Булевы значения
def isTrue : Bool := true

-- Простое утверждение (теорема)
theorem add_comm (a b : Nat) : a + b = b + a := by
  rw [Nat.add_comm]  -- тактика: применить коммутативность

-- Проверка теоремы
#check add_comm
def main : IO Unit := do
  IO.println "Lean4 basics complete!"
