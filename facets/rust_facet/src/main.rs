mod models;
mod graph;
mod parser;

use graph::DependencyGraph;
use parser::load_atoms_from_json;

fn main() {
    println!("=== PolyAtom Core: Integration Mode ===");

    // Путь к данным от Racket
    let input_path = "/home/yuri/workbench/polyatom_core/artifacts/atoms_data.json";

    println!("Читаем данные из: {}", input_path);

    // 1. Загружаем атомы (данные от Racket)
    match load_atoms_from_json(input_path) {
        Ok(atoms) => {
            println!("Загружено атомов: {}", atoms.len());

            // 2. Строим граф (логика Rust)
            let mut graph = DependencyGraph::new();
            
            // Сначала добавляем все атомы в граф
            for atom in &atoms {
                if let Err(e) = graph.add_atom(atom.clone()) {
                    println!("Ошибка добавления атома {:?}: {:?}", atom.id, e);
                }
            }

            // Затем добавляем связи (ребра)
            for atom in &atoms {
                // В нашей модели атом хранит список своих зависимостей.
                // Значит, для каждой зависимости 'dep' создаем ребро: atom.id -> dep
                for dep_id in &atom.dependencies {
                    if let Err(e) = graph.add_edge(&atom.id, dep_id) {
                        println!("Ошибка связи {} -> {}: {:?}", atom.id, dep_id, e);
                    }
                }
            }

            // 3. Запускаем планировщик (топологическая сортировка)
            println!("\nЗапуск планировщика...");
            match graph.topological_sort() {
                Ok(plan) => {
                    println!("\n✅ Успех! План выполнения:");
                    for (i, id) in plan.iter().enumerate() {
                        println!("  {}. {}", i + 1, id);
                    }
                }
                Err(e) => println!("\n❌ Ошибка планирования: {:?}", e),
            }
        }
        Err(e) => println!("❌ Ошибка загрузки данных: {:?}", e),
    }
    
    println!("\n=== Integration Complete ===");
}
