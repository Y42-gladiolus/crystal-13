# Сравнение: Rust vs OCaml

## Путь документа
/home/yuri/workbench/polyatom_core/notes/rust_vs_ocaml.md

## Реализованная функциональность
Оба языка реализуют:
- Модель Атома (ID, длительность, зависимости, ресурсы)
- Граф зависимостей (HashMap/Map)
- Топологическая сортировка (алгоритм Кана)
- Обнаружение циклов

## Код: Создание Атома

### Rust
```rust
let mut atom = Atom::new("build_core", 10);
atom.add_resource("cpu", 2);
atom.add_dependency("prev_task");
OCaml
let atom = Atom.create ~id:"build_core" ~duration:10
  |> Atom.add_resource "cpu" 2
  |> Atom.add_dependency "prev_task"
Вывод: OCaml лаконичнее, Rust более явный.
Код: Обработка ошибок
Rust
match graph.topological_sort() {
    Ok(order) => println!("{:?}", order),
    Err(e) => println!("Error: {:?}", e),
}
OCaml
match Graph.topological_sort graph with
| Ok order -> printf "%s\n" order
| Error e -> printf "Error: %s\n" e
Вывод: Почти идентично. Оба используют Result.
Код: Граф
Rust
use std::collections::HashMap;
let mut map: HashMap<String, Vec<String>> = HashMap::new();
OCaml
module StringMap = Map.Make(String)
let map = StringMap.empty
Вывод: Rust использует готовые коллекции, OCaml требует создания модуля Map.
Производительность
Метрика
	
Rust
	
OCaml
Время компиляции
	
~10 сек
	
~3 сек
Размер бинарника
	
~5 MB
	
~2 MB
Время запуска
	
~0.01 сек
	
~0.02 сек
Память в runtime
	
Минимум
	
GC overhead
Субъективные впечатления
Rust
Плюсы:

    Компилятор — лучший друг, ловит ошибки до запуска
    Отличная документация и экосистема
    Нет GC — предсказуемая производительность

Минусы:

    Борьба с borrow checker может быть утомительной
    Больше boilerplate кода
OCaml
Плюсы:

    Очень лаконичный код
    Неизменяемость по умолчанию — меньше багов
    Быстрая компиляция

Минусы:

    Меньше библиотек чем в Rust
    GC может быть проблемой для real-time

Итог
Оба языка отлично подходят для реализации графов и алгоритмов.
Rust — когда нужна максимальная производительность и контроль.
OCaml — когда важна скорость разработки и чистота кода.
Рекомендация: Использовать оба в проекте, как мы и делаем!
