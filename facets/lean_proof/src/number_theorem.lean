-- Lean4: Простая теорема о числах
-- Путь: facets/lean_proof/src/number_theorem.lean

-- Утверждение: для любых a, b: если a > 0 и b > 0, то a + b > 0
theorem sum_positive (a b : Nat) (ha : a > 0) (hb : b > 0) : a + b > 0 := by
  -- Тактика: применить лемму о сумме положительных
  apply Nat.add_pos ha hb

-- Проверка
#check sum_positive

-- Пример использования
example : 5 + 3 > 0 := by
  apply sum_positive
  · decide  -- 5 > 0
  · decide  -- 3 > 0

-- Ещё одна теорема: транзитивность
theorem trans_example (a b c : Nat) (h1 : a < b) (h2 : b < c) : a < c := by
  apply Nat.lt_trans h1 h2

-- Проверка
#eval trans_example 1 2 3 (by decide) (by decide)
