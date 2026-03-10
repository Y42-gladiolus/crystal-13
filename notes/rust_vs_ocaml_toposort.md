# Сравнение: Топологическая сортировка в Rust vs OCaml

## Путь документа
/home/yuri/workbench/polyatom_core/notes/rust_vs_ocaml_toposort.md

## Алгоритм
Оба языка реализуют **алгоритм Кана**:
1. Считать входящие степени
2. Взять вершины со степенью 0 в очередь
3. Обрабатывать очередь, уменьшая степени зависимых
4. Проверить что все вершины обработаны (нет циклов)

## Код: Инициализация

### Rust
```rust
let mut in_degree: HashMap<AtomId, usize> = HashMap::new();
let mut queue: VecDeque<AtomId> = VecDeque::new();

for atom_id in self.atoms.keys() {
    let deps = self.edges.get(atom_id).map(|v| v.len()).unwrap_or(0);
    in_degree.insert(atom_id.clone(), deps);
    if deps == 0 { queue.push_back(atom_id.clone()); }
}
OCaml
let (in_degree, reverse_edges) = 
  List.fold_left (fun (deg_map, rev_map) atom ->
    let deps = atom.dependencies in
    let deg_map' = StringMap.add atom.id (List.length deps) deg_map in
    (* ... построение reverse_edges ... *)
    (deg_map', rev_map')
  ) (empty_map, empty_rev) atoms
Сравнение:
Аспект
	
Rust
	
OCaml
Мутабельность
	
mut явно
	
Неизменяемо, новые значения
Коллекции
	
HashMap, VecDeque
	
Map.Make, список как очередь
Итерация
	
for ... in
	
List.fold_left, StringMap.fold
Клонирование
	
.clone() часто
	
Копирование через новые записи
Код: Основной цикл
Rust
while let Some(current) = queue.pop_front() {
    result.push(current.clone());
    if let Some(dependents) = self.reverse_edges.get(&current) {
        for dependent in dependents {
            if let Some(degree) = in_degree.get_mut(dependent) {
                *degree -= 1;
                if *degree == 0 { queue.push_back(dependent.clone()); }
            }
        }
    }
}
OCaml
let rec run state =
  match state.queue with
  | [] -> List.rev state.result
  | current :: rest ->
      let dependents = StringMap.find_opt current state.reverse_edges |> Option.value ~default:[] in
      let (in_degree', queue') = 
        List.fold_left (fun (deg_map, q) dep -> ...) in
      run { state with in_degree = in_degree'; queue = queue'; result = current :: state.result }
Сравнение:
Аспект
	
Rust
	
OCaml
Цикл
	
while let
	
Рекурсия let rec
Обновление состояния
	
*degree -= 1 (mutable)
	
{ state with field = new } (immutable)
Очередь
	
VecDeque::pop_front/push_back
	
Список: head :: tail
Читаемость
	
Явный императивный стиль
	
Декларативный, но требует привычки
Производительность (оценка)
Метрика
	
Rust
	
OCaml
Время компиляции
	
~30 сек (первая с зависимостями)
	
~3 сек
Время запуска
	
~0.01 сек
	
~0.02 сек
Память (4 атома)
	
~2 MB
	
~3 MB (GC overhead)
Размер бинарника
	
~5 MB
	
~2 MB
Субъективные впечатления
Rust
Плюсы:

    Явное управление памятью, нет сюрпризов
    Отличные сообщения об ошибках компилятора
    Встроенные тесты
Минусы:

    Больше бойлерплейта
    Borrow checker требует дисциплины
OCaml
Плюсы:

    Очень лаконичный код
    Неизменяемость по умолчанию = меньше багов
    Быстрая компиляция
Минусы:

    Меньше подсказок от компилятора в runtime
    Требует привычки к функциональному стилю
Вывод
Оба языка отлично справляются с задачей. 
Rust — когда нужен контроль и предсказуемость производительности.
OCaml — когда важна скорость разработки и чистота архитектуры.
    «Один алгоритм, два мира. Выбор инструмента зависит от цели, а не от моды.»

