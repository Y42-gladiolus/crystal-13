# Алгоритм: Граф Зависимостей (Rust)

## Путь документа
/home/yuri/workbench/polyatom_core/notes/algorithms/rust_dependency_graph.md

## Цель
Реализация структуры для хранения зависимостей между атомами и топологической сортировки.

## Структура данных

### Atom (Атом)
```rust
pub struct Atom {
    pub id: String,              // Уникальный ID
    pub duration: u32,           // Время выполнения
    pub dependencies: Vec<String>, // Список зависимостей
    pub resources: HashMap<String, u32>, // Ресурсы
}
DependencyGraph (Граф)
pub struct DependencyGraph {
    atoms: HashMap<AtomId, Atom>,      // Все атомы
    edges: HashMap<AtomId, Vec<AtomId>>, // Кто от кого зависит
    reverse_edges: HashMap<AtomId, Vec<AtomId>>, // Обратные связи
}
Алгоритм: Топологическая Сортировка (Кана)
Вход

    Граф G = (V, E) без циклов

Выход

    Вектор атомов в порядке выполнения
    Или ошибка CycleDetected если есть цикл
Шаги алгоритма

    Инициализация
        Создать HashMap in_degree для хранения количества входящих рёбер
        Создать очередь queue для атомов без зависимостей
        Создать вектор result для итогового порядка
    Подсчёт степеней
Для каждого атома A в графе:
    in_degree[A] = количество зависимостей A
    Если in_degree[A] == 0:
        Добавить A в queue
Обработка очереди
Пока queue не пуста:
    Извлечь текущий атом C из queue
    Добавить C в result
    
    Для каждого атома D, который зависит от C:
        in_degree[D] -= 1
        Если in_degree[D] == 0:
            Добавить D в queue
Проверка на циклы
Если result.len() != количество всех атомов:
    Вернуть ошибку CycleDetected
Иначе:
    Вернуть result
Сложность

    Время: O(|V| + |E|)
    Память: O(|V| + |E|)
Ключевые моменты для реализации

    Два словаря рёбер: Прямые (кто от кого зависит) и обратные (кто зависит от этого). Обратные нужны для эффективного обновления in_degree.
    Проверка циклов: Если после обработки очереди остались атомы — значит есть цикл.
    Безопасность: Использовать Result для обработки ошибок, не паниковать.


Тестовые сценарии

    Простой граф (A -> B)
    Граф с несколькими зависимостями (A -> B, A -> C, B+C -> D)
    Граф с циклом (A -> B -> A)
    Пустой граф
Тестовые сценарии

    Простой граф (A -> B)
    Граф с несколькими зависимостями (A -> B, A -> C, B+C -> D)
    Граф с циклом (A -> B -> A)
    Пустой граф
Ссылки

    Исходник: /home/yuri/workbench/polyatom_core/facets/rust_facet/src/graph/dependency.rs
    Тесты: /home/yuri/workbench/polyatom_core/facets/rust_facet/src/graph/dependency.rs (модуль tests)
    EOF
