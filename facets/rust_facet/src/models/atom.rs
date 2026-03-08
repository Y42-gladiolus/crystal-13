//! Модель Атома (Задачи)
//! Путь: /home/yuri/workbench/polyatom_core/facets/rust_facet/src/models/atom.rs

use std::collections::HashMap;

/// Уникальный идентификатор атома
pub type AtomId = String;

/// Потребляемые ресурсы (имя -> количество)
pub type ResourceMap = HashMap<String, u32>;

/// Атом - базовая единица работы в системе
#[derive(Debug, Clone)]
pub struct Atom {
    /// Уникальный ID
    pub id: AtomId,
    /// Длительность выполнения (в условных единицах времени)
    pub duration: u32,
    /// Список ID атомов, от которых зависит этот
    pub dependencies: Vec<AtomId>,
    /// Потребляемые ресурсы
    pub resources: ResourceMap,
}

impl Atom {
    /// Конструктор атома
    pub fn new(id: &str, duration: u32) -> Self {
        Atom {
            id: id.to_string(),
            duration,
            dependencies: Vec::new(),
            resources: HashMap::new(),
        }
    }

    /// Добавить зависимость
    pub fn add_dependency(&mut self, dependency_id: &str) {
        self.dependencies.push(dependency_id.to_string());
    }

    /// Добавить ресурс
    pub fn add_resource(&mut self, name: &str, amount: u32) {
        self.resources.insert(name.to_string(), amount);
    }

    /// Проверка, есть ли зависимости
    pub fn has_dependencies(&self) -> bool {
        !self.dependencies.is_empty()
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_atom_creation() {
        let atom = Atom::new("test_atom", 10);
        assert_eq!(atom.id, "test_atom");
        assert_eq!(atom.duration, 10);
        assert!(!atom.has_dependencies());
    }

    #[test]
    fn test_atom_with_dependency() {
        let mut atom = Atom::new("child", 5);
        atom.add_dependency("parent");
        assert!(atom.has_dependencies());
        assert_eq!(atom.dependencies.len(), 1);
    }
}
