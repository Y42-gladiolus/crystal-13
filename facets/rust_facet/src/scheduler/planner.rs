//! Планировщик задач
pub struct Planner {
    pub name: String,
}

impl Planner {
    pub fn new(name: &str) -> Self {
        Planner { name: name.to_string() }
    }
}
