# Войны с Компиляторами: Журнал Ошибок и Решений

## Путь документа
/home/yuri/workbench/polyatom_core/notes/compiler_wars.md

## Философия
Каждая ошибка компилятора — это не провал, а урок. Компилятор не враг, он учитель, который указывает на неточности в мышлении.

## Как вести этот журнал
1. Записывай полную ошибку (copy-paste из терминала)
2. Описывай, что ты пытался сделать
3. Записывай решение
4. Отмечай, какой урок извлёк

---

# Rust Wars

## Ошибка #1: Unresolved Import AtomId
**Дата:** 2026-01-XX
**Файл:** `/home/yuri/workbench/polyatom_core/facets/rust_facet/src/graph/dependency.rs`

### Текст ошибки
error[E0432]: unresolved import crate::models::AtomId
 --> src/graph/dependency.rs:5:27
  |
5 | use crate::models::{Atom, AtomId};
  |                           ^^^^^^ no AtomId in models

### Что пытался сделать
Импортировать тип `AtomId` из модуля `models` в модуль `graph`.

### Причина
Тип `AtomId` был объявлен в `atom.rs`, но не экспортирован через `mod.rs`.

### Решение
Изменил `/home/yuri/workbench/polyatom_core/facets/rust_facet/src/models/mod.rs`:
```rust
// Было:
pub mod atom;
pub use atom::Atom;

// Стало:
pub mod atom;
pub use atom::Atom;
pub use atom::AtomId;
pub use atom::ResourceMap;
Урок
В Rust модульная система требует явного экспорта. Если тип не в mod.rs — его не видно за пределами модуля.
Ошибка #2: Dead Code Warnings
Дата: 2026-01-XX
Файл: /home/yuri/workbench/polyatom_core/facets/rust_facet/src/models/atom.rs
Текст ошибки
warning: field `duration` is never read
warning: method `has_dependencies` is never used
warning: struct `Planner` is never constructed
Что пытался сделать
Создал структуру с полями и методами для будущего использования.
Причина
Rust предупреждает о коде, который компилируется, но не используется. Это помогает избежать "мёртвого груза".
Решение (временное)
Добавить атрибут #[allow(dead_code)] для кода, который будет использован позже:
#[allow(dead_code)]
pub struct Atom { ... }
Или использовать код в main.rs/тестах.
Урок
Rust не любит неиспользуемый код. Либо используй, либо удаляй, либо явно разрешай предупреждение.
OCaml Wars
Ошибка #1: Invalid dune-project Format
Дата: 2026-01-XX
Файл: /home/yuri/workbench/polyatom_core/facets/ocaml_facet/dune-project
Текст ошибки
File "dune-project", line 1, characters 0-19:
1 | (lang dune-project)
    ^^^^^^^^^^^^^^^^^^^
Error: Invalid first line, expected: (lang <lang> <version>)
Что пытался сделать
Создать файл проекта для системы сборки dune.
Причина
Неправильный синтаксис. Ожидалось (lang dune <version>), а написал (lang dune-project).
Решение
;; Было:
(lang dune-project)

;; Стало:
(lang dune 3.0)
Ошибка #2: Unknown Language "dune-project"
Дата: 2026-01-XX
Текст ошибки
File "dune-project", line 1, characters 6-18:
1 | (lang dune-project 3.0)
          ^^^^^^^^^^^^
Error: Unknown language "dune-project".
Что пытался сделать
Исправить предыдущую ошибку, добавив версию.
Причина
Всё ещё использовал dune-project вместо dune.
Решение
;; Было:
(lang dune-project 3.0)

;; Стало:
(lang dune 3.0)
Урок
Читай ошибки внимательно. Компилятор прямо сказал: "Unknown language dune-project".

Общие Паттерны Ошибок
Паттерн 1: Экспорт модулей
Язык
	
Проблема
	
Решение
Rust
	
Тип не виден за пределами модуля
	
Добавить pub use в mod.rs
OCaml
	
Модуль не найден
	
Проверить dune файл и имена модулей
Паттерн 2: Мёртвый код
Язык
	
Проблема
	
Решение
Rust
	
dead_code warning
	
Использовать код или #[allow(dead_code)]
OCaml
	
unused variable
	
Добавить _ перед именем переменной
Паттерн 3: Формат файлов конфигурации
Язык
	
Файл
	
Частая ошибка
Rust
	
Cargo.toml
	
Неправильный синтаксис TOML
OCaml
	
dune-project
	
Неправильный lang
Lean
	
lean-toolchain
	
Неправильная версия
Методология Отладки
Шаг 1: Прочитай ошибку полностью
Не пропускай ни одной строки. Часто решение в последней строке.
Шаг 2: Найди файл и строку
Ошибка указывает точное место. Иди туда.
Шаг 3: Пойми, что компилятор ожидает
Читай сообщение как инструкцию, а не как критику.
Шаг 4: Исправь и перепроверь
Одно изменение за раз. Не исправляй 10 ошибок сразу.
Шаг 5: Запиши урок
Если не запишешь — забудешь и повторишь ошибку.
Статистика Войн
Язык
	
Ошибок
	
Решено
	
В процессе
Rust
	
2
	
2
	
0
OCaml
	
2
	
1
	
1
ATS2
	
0
	
0
	
0
Lean
	
0
	
0
	
0
Racket
	
0
	
0
	
0
Julia
	
0
	
0
	
0
Всего уроков извлечено: 4
Цитаты для Мотивации

    "Компилятор всегда прав. Если ты думаешь иначе — ты ещё не понял ошибку."

    "Каждый warning — это подарок. Он показывает, где код можно улучшить."

    "Война с компилятором заканчивается не победой, а пониманием."


## Ошибка #3: Module Doesn't Exist (Dune)
**Дата:** 2026-01-XX
**Файл:** `/home/yuri/workbench/polyatom_core/facets/ocaml_facet/dune`

### Текст ошибки
File "dune", line 3, characters 10-14:
3 |  (modules main atom graph))
              ^^^^
Error: Module Main doesn't exist.

### Что пытался сделать
Указать модули для сборки в файле dune.

### Причина
1. Имена модулей в Dune должны быть с **Заглавной Буквы** (Main, а не main).
2. Не была указана директория `src`, где лежат файлы.

### Решение
```lisp
;; Было:
(modules main atom graph)

;; Стало:
(modules Main Atom Graph)
(source_dirs src)
Урок
Dune чувствителен к регистру имен модулей. Файл foo.ml = модуль Foo.
Всегда указывай source_dirs, если код не в корне проекта.

## Ошибка #5: Unknown Field "source_dirs"
**Дата:** 2026-01-XX
**Файл:** `/home/yuri/workbench/polyatom_core/facets/ocaml_facet/dune`

### Текст ошибки
File "dune", line 4, characters 2-13:
4 |  (source_dirs src))
      ^^^^^^^^^^^
Error: Unknown field "source_dirs"

### Что пытался сделать
Указать директорию с исходниками в dune файле.

### Причина
Поле `source_dirs` появилось в Dune 2.0+. В старых версиях
нужно класть файл `dune` внутрь папки с исходниками.

### Решение
Переместил файл dune из корня в src/:
/home/yuri/workbench/polyatom_core/facets/ocaml_facet/dune
  ↓ (перемещён)
/home/yuri/workbench/polyatom_core/facets/ocaml_facet/src/dune

### Урок
Версии инструментов имеют значение. Если поле неизвестно —
проверь версию и документацию для своей версии.


## Ошибка #6: ФИНАЛ — OCaml Запущен!
**Дата:** 2026-01-XX
**Статус:** ✅ РЕШЕНО

### Итог войны с OCaml
| Проблема | Решение |
|----------|---------|
| dune-project формат | `(lang dune 3.0)` |
| public_name требует .opam | Убрал public_name |
| source_dirs неизвестно | Переместил dune в src/ |
| Регистр имён модулей | Main, Atom, Graph (с большой) |

### Вывод
OCaml собран и запущен. Топологическая сортировка работает.
Граф зависимостей построен правильно.


---

# ФИНАЛЬНАЯ СТАТИСТИКА ВОЙН

| Язык | Ошибок | Решено | Уроков |
|------|--------|--------|--------|
| Rust | 2 | 2 | 2 |
| OCaml | 5 | 5 | 5 |
| ATS2 | 0 | 0 | 0 |
| Lean | 0 | 0 | 0 |
| Racket | 0 | 0 | 0 |
| Julia | 0 | 0 | 0 |
| Z3 | 0 | 0 | 0 |

**Всего уроков извлечено:** 7

**Статус проекта:** 2 из 7 граней работают ✅


## Ошибка #9: Racket JSON Export - Пустой файл
**Дата:** 2026-01-XX
**Симптом:** Файл atoms_data.json создан, но пустой (0 байт)

**Причина:**
- `hash->list` возвращает список cons-пар, а не jsexpr
- `jsexpr->string` не может сериализовать Racket hash в JSON
- `hash` vs `hasheq` — разные типы хешей, только hasheq совместим с JSON

**Решение:**
1. Использовать `hasheq` вместо `hash` для создания атомов
2. Использовать `write-json` вместо `jsexpr->string`
3. Явно конвертировать через `hash-map` в JSON-совместимую структуру

**Урок:**
- В Racket `hash` и `hasheq` — это разные типы!
- JSON библиотека требует `hasheq` (символьные ключи)
- Всегда тестируй сериализацию на простом примере перед интеграцией

**Время на отладку:** ~20 минут

## Ошибка #10: Racket JSON - Символы vs Строки
**Дата:** 2026-01-XX
**Симптом:** `write-json: expected argument of type <legal JSON value>; given: 'build_core`

**Причина:**
- В Racket `'build_core` — это символ (symbol)
- JSON принимает только строки (strings): `"build_core"`
- `write-json` строго типизирован, не делает авто-конвертацию

**Решение:**
1. Создать функцию-конвертер `hash->jsexpr`
2. Конвертировать все символы в строки через `symbol->string`
3. Конвертировать списки символов рекурсивно

**Урок:**
- Racket symbols ≠ JSON strings
- Всегда проверяй типы данных перед сериализацией
- `jsexpr` в Racket — это отдельный тип, не любой hash

**Время на отладку:** ~15 минут

## Ошибка #12: Файл не создаётся в artifacts/
**Дата:** 2026-01-XX
**Симптом:** Racket не создаёт файл, ошибка "No such file or directory"

**Возможные причины:**
1. Папка artifacts/ не существует
2. Нет прав на запись
3. Racket не может открыть файл (блокировка, SELinux, etc.)

**Метод диагностики:**
1. Проверить существование папки: `ls -la .../artifacts/`
2. Проверить права: `touch .../artifacts/test.txt`
3. Проверить Racket отдельно от JSON: `(displayln "test" (open-output-file ...))`
4. Проверить JSON отдельно от файла: `(jsexpr->string ...)`

**Урок:**
- Всегда проверяй существование директории перед записью
- Тестируй каждую часть отдельно (файл, JSON, код)
- Минимальный воспроизводимый пример — лучший друг отладки


## Ошибка #13: Racket #:exists "replace" vs 'replace
**Дата:** 2026-01-XX
**Симптом:** `open-output-file: contract violation; expected: symbol, given: "replace"`

**Причина:**
- В Racket ключевые параметры (`#:exists`) требуют **символы**
- `"replace"` — это строка (неправильно)
- `'replace` — это символ (правильно)

**Решение:**
```racket
;; Неправильно:
#:exists "replace"

;; Правильно:
#:exists 'replace
Урок:

    В Racket строки = "text", символы = 'text
    Ключевые аргументы почти всегда требуют символы
    Внимательно читай контракт ошибки — там прямо указано что ожидается
Время на отладку: ~10 минут
Статус: ✅ РЕШЕНО

## Ошибка #19: OCaml Yojson - map vs List.map
**Дата:** 2026-01-XX
**Файл:** `/home/yuri/workbench/polyatom_core/facets/ocaml_facet/src/json_parser.ml`

### Текст ошибки
Error: This expression has type Yojson.Basic.t -> string
       but an expression was expected of type Yojson.Basic.t -> Yojson.Basic.t

### Причина
- `to_list` возвращает `Yojson.Basic.t list`
- `map` из `Yojson.Basic.Util` — это ` (Yojson.Basic.t -> Yojson.Basic.t) -> Yojson.Basic.t -> Yojson.Basic.t`
- `to_string` — это `Yojson.Basic.t -> string`
- Типы не совпадают: `string` ≠ `Yojson.Basic.t`

### Решение
```ocaml
(* НЕПРАВИЛЬНО: *)
dependencies = json |> member "dependencies" |> to_list |> map to_string

(* ПРАВИЛЬНО - вариант 1: *)
dependencies = json |> member "dependencies" |> to_list |> List.map to_string

(* ПРАВИЛЬНО - вариант 2 (ещё лучше): *)
dependencies = json |> member "dependencies" |> filter_list to_string
Урок

    В OCaml map и List.map — это разные функции с разными сигнатурами
    Yojson.Basic.Util.map работает внутри monadic pipeline, а не со списками
    Всегда проверяй тип функции перед использованием в конвейере |>
Время на отладку: ~15 минут
Статус: ✅ РЕШЕНО

---

## 🏆 ПОБЕДА: OCaml Интеграция

**Дата:** 2026-01-XX
**Время на отладку:** ~30 минут
**Ошибок:** 1 (map vs List.map)

### Итоговая статистика проекта

| Язык | Статус | Интеграция | Ошибок отлажено |
|------|--------|------------|-----------------|
| Rust | ✅ | ✅ JSON | 10+ |
| OCaml | ✅ | ✅ JSON | 1 |
| Racket | ✅ | ✅ JSON | 18+ |
| ATS2 | ⏳ |  | 0 |
| Lean4 | ⏳ |  | 3+ |

### Прогресс
Интеграция: 3/7 граней работают ✅
Верификация: 0/2 готовы ⏳
Оптимизация: 0/2 отложены ⏳

### Цитата этапа
> «Каждая успешная интеграция — это не просто код. Это мост между мирами.»


## Ошибка #20: OCaml Comment Syntax
**Дата:** 2026-01-XX
**Файл:** `topo_sort.ml`

### Текст ошибки
File "src/topo_sort.ml", line 14, characters 42-44:
14 |   queue : queue;                          /* Атомы, готовые к выполнению */
                                               ^^
Error: Syntax error

### Причина
- В OCaml комментарии пишутся как `(* текст *)`
- Синтаксис `/* текст */` — из C/Java/Rust, не работает в OCaml
- Компилятор видит `/` и `*` как операторы, а не начало комментария

### Решение
```ocaml
(* Правильно для OCaml: *)
type state = {
  queue : queue;  (* Атомы, готовые к выполнению *)
  result : string list;  (* Итоговый порядок *)
}
Урок

    Каждый язык имеет свой синтаксис комментариев:
        // и /* */ — C, Rust, Java, JavaScript
        # — Python, Racket, Ruby
        (* *) — OCaml, F#
        -- и {- -} — Haskell
    При переключении между языками — проверяй синтаксис!
Время на отладку: ~2 минуты
Статус: ✅ РЕШЕНО

## Ошибка #21: Ложный цикл в топологической сортировке
**Дата:** 2026-01-XX
**Файл:** `topo_sort.ml`

### Симптом
❌ Обнаружен цикл в атомах: [run_tests, compile_libs, deploy]
(Но цикла нет! Граф ациклический.)

### Причина
В функции `init_state` при построении `reverse_edges`:
```ocaml
(* НЕПРАВИЛЬНО: *)
let dependents = match StringMap.find_opt dep acc with
  | Some lst -> dep :: lst  (* Добавляем dep, а не текущий атом! *)
Если атом A зависит от B, то:

    Прямое ребро: A -> B (A зависит от B)
    Обратное ребро должно быть: B -> [A] (B имеет зависимым A)

Но код делал: B -> [B], что создавало ложную связь и детектировало цикл.
Решение
(* ПРАВИЛЬНО: *)
let dependents = match StringMap.find_opt dep acc with
  | Some lst -> atom_id :: lst  (* Добавляем текущий атом как зависимого *)
Урок

    Направление рёбер — критически важно в графовых алгоритмах
    Тестируй на простых случаях: граф из 2-3 узлов перед сложными
    Визуализируй граф при отладке: распечатай рёбра до запуска алгоритма
    Ложные циклы — частый баг при построении обратных связей

Как отлаживать графовые алгоритмы
(* Добавить отладочный вывод в init_state: *)
printf "Reverse edges:\n";
StringMap.iter (fun k v -> 
  printf "  %s -> [%s]\n" k (String.concat ", " v)
) reverse_edges;
Время на отладку: ~20 минут
Статус: ✅ РЕШЕНО
