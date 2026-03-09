//! Парсер входных данных (JSON из Racket)
//! Путь: /home/yuri/workbench/polyatom_core/facets/rust_facet/src/parser.rs

use std::fs;
use serde::Deserialize;
use crate::models::Atom;

// Временная структура для десериализации JSON
#[derive(Debug, Deserialize)]
pub struct ExternalAtom {
    pub id: String,
    pub duration: u32,
    pub dependencies: Vec<String>,
    #[serde(default)]
    pub resources: Vec<(String, u32)>,
}

// Ошибки парсинга
#[derive(Debug)]
pub enum ParseError {
    IoError(String),
    JsonError(String),
}

// Конвертация из "внешнего" атома в "наш" внутренний
impl From<ExternalAtom> for Atom {
    fn from(ext: ExternalAtom) -> Self {
        let mut atom = Atom::new(&ext.id, ext.duration);
        for dep in ext.dependencies {
            atom.add_dependency(&dep);
        }
        atom
    }
}

// Главная функция: прочитать файл и вернуть список атомов
pub fn load_atoms_from_json(filepath: &str) -> Result<Vec<Atom>, ParseError> {
    // 1. Читаем файл целиком
    let content = fs::read_to_string(filepath)
        .map_err(|e| ParseError::IoError(e.to_string()))?;

    // 2. Парсим JSON - теперь ожидаем список атомов напрямую
    let atoms_data: Vec<ExternalAtom> = serde_json::from_str(&content)
        .map_err(|e| ParseError::JsonError(e.to_string()))?;

    // 3. Конвертируем во внутренние Atom
    let atoms: Vec<Atom> = atoms_data.into_iter()
        .map(Atom::from)
        .collect();

    Ok(atoms)
}
