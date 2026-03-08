//! Граф зависимостей атомов
//! Путь: /home/yuri/workbench/polyatom_core/facets/rust_facet/src/graph/dependency.rs

use std::collections::{HashMap, VecDeque};
use crate::models::{Atom, AtomId};

/// Ошибки работы с графом
#[derive(Debug, Clone)]
pub enum GraphError {
    CycleDetected(Vec<AtomId>),
    AtomNotFound(AtomId),
    InvalidDependency { from: AtomId, to: AtomId },
}

/// Граф зависимостей
pub struct DependencyGraph {
    atoms: HashMap<AtomId, Atom>,
    edges: HashMap<AtomId, Vec<AtomId>>,
    reverse_edges: HashMap<AtomId, Vec<AtomId>>,
}

impl DependencyGraph {
    pub fn new() -> Self {
        DependencyGraph {
            atoms: HashMap::new(),
            edges: HashMap::new(),
            reverse_edges: HashMap::new(),
        }
    }

    pub fn add_atom(&mut self, atom: Atom) -> Result<(), GraphError> {
        let id = atom.id.clone();
        if self.atoms.contains_key(&id) {
            return Err(GraphError::AtomNotFound(id));
        }
        self.atoms.insert(id.clone(), atom);
        self.edges.insert(id.clone(), Vec::new());
        self.reverse_edges.insert(id, Vec::new());
        Ok(())
    }

    pub fn add_edge(&mut self, from: &str, to: &str) -> Result<(), GraphError> {
        if !self.atoms.contains_key(from) || !self.atoms.contains_key(to) {
            return Err(GraphError::AtomNotFound(from.to_string()));
        }
        if let Some(deps) = self.edges.get_mut(from) {
            deps.push(to.to_string());
        }
        if let Some(dependents) = self.reverse_edges.get_mut(to) {
            dependents.push(from.to_string());
        }
        Ok(())
    }

    pub fn topological_sort(&self) -> Result<Vec<AtomId>, GraphError> {
        let mut in_degree: HashMap<AtomId, usize> = HashMap::new();
        let mut queue: VecDeque<AtomId> = VecDeque::new();
        let mut result: Vec<AtomId> = Vec::new();

        for atom_id in self.atoms.keys() {
            let deps = self.edges.get(atom_id).map(|v| v.len()).unwrap_or(0);
            in_degree.insert(atom_id.clone(), deps);
            if deps == 0 {
                queue.push_back(atom_id.clone());
            }
        }

        while let Some(current) = queue.pop_front() {
            result.push(current.clone());
            if let Some(dependents) = self.reverse_edges.get(&current) {
                for dependent in dependents {
                    if let Some(degree) = in_degree.get_mut(dependent) {
                        *degree -= 1;
                        if *degree == 0 {
                            queue.push_back(dependent.clone());
                        }
                    }
                }
            }
        }

        if result.len() != self.atoms.len() {
            let remaining: Vec<AtomId> = self.atoms.keys()
                .filter(|k| !result.contains(k))
                .cloned()
                .collect();
            return Err(GraphError::CycleDetected(remaining));
        }

        Ok(result)
    }

    pub fn get_atom(&self, id: &str) -> Option<&Atom> {
        self.atoms.get(id)
    }

    pub fn len(&self) -> usize {
        self.atoms.len()
    }
}

impl Default for DependencyGraph {
    fn default() -> Self {
        Self::new()
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_simple_graph() {
        let mut graph = DependencyGraph::new();
        let a = Atom::new("A", 10);
        let b = Atom::new("B", 5);
        graph.add_atom(a).unwrap();
        graph.add_atom(b).unwrap();
        graph.add_edge("B", "A").unwrap();
        let order = graph.topological_sort().unwrap();
        assert_eq!(order[0], "A");
    }

    #[test]
    fn test_cycle_detection() {
        let mut graph = DependencyGraph::new();
        let a = Atom::new("A", 10);
        let b = Atom::new("B", 5);
        graph.add_atom(a).unwrap();
        graph.add_atom(b).unwrap();
        graph.add_edge("A", "B").unwrap();
        graph.add_edge("B", "A").unwrap();
        let result = graph.topological_sort();
        assert!(matches!(result, Err(GraphError::CycleDetected(_))));
    }
}
