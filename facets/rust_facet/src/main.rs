mod models;
mod graph;
mod scheduler;

use models::Atom;
use graph::DependencyGraph;

fn main() {
    println!("=== PolyAtom Core: Rust Facet ===");
    
    let mut graph = DependencyGraph::new();

    let mut atom_a = Atom::new("build_core", 10);
    atom_a.add_resource("cpu", 2);
    graph.add_atom(atom_a).unwrap();

    let mut atom_b = Atom::new("compile_libs", 5);
    atom_b.add_dependency("build_core");
    graph.add_atom(atom_b).unwrap();
    graph.add_edge("compile_libs", "build_core").unwrap();

    let mut atom_c = Atom::new("run_tests", 8);
    atom_c.add_dependency("build_core");
    graph.add_atom(atom_c).unwrap();
    graph.add_edge("run_tests", "build_core").unwrap();

    let mut atom_d = Atom::new("deploy", 3);
    atom_d.add_dependency("compile_libs");
    atom_d.add_dependency("run_tests");
    graph.add_atom(atom_d).unwrap();
    graph.add_edge("deploy", "compile_libs").unwrap();
    graph.add_edge("deploy", "run_tests").unwrap();

    println!("Атомов в графе: {}", graph.len());

    match graph.topological_sort() {
        Ok(order) => {
            println!("Порядок выполнения:");
            for (i, id) in order.iter().enumerate() {
                println!("  {}. {}", i + 1, id);
            }
        }
        Err(e) => println!("Ошибка графа: {:?}", e),
    }
}
