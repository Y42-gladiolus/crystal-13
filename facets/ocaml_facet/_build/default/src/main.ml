(* PolyAtom Core: OCaml Integration + TopoSort *)
open Printf

let () =
  printf "=== PolyAtom Core: OCaml + TopoSort ===\n\n";
  
  let filepath = "/home/yuri/workbench/polyatom_core/artifacts/atoms_data.json" in
  printf "Читаем: %s\n" filepath;
  
  try
    (* 1. Загружаем атомы *)
    let atoms = Json_parser.load_atoms filepath in
    printf "✅ Загружено атомов: %d\n\n" (List.length atoms);
    
    (* 2. Выводим атомы *)
    printf "Атомы:\n";
    List.iter (fun atom ->
      printf "  • %s (duration: %d, deps: [%s])\n"
        atom.Json_parser.id
        atom.Json_parser.duration
        (String.concat ", " atom.Json_parser.dependencies)
    ) atoms;
    
    (* 3. Топологическая сортировка *)
    printf "\n🔄 Запуск топологической сортировки...\n";
    match Topo_sort.sort atoms with
    | Ok plan ->
        printf "\n✅ План выполнения:\n";
        List.iteri (fun i id -> printf "  %d. %s\n" (i + 1) id) plan;
        printf "\n🎉 OCaml интеграция + сортировка успешна!\n"
    | Error cycle ->
        printf "\n❌ Обнаружен цикл в атомах: [%s]\n" (String.concat ", " cycle)
    
  with
  | Yojson.Json_error msg -> 
      printf "❌ JSON ошибка: %s\n" msg
  | Failure msg -> 
      printf "❌ Ошибка парсинга: %s\n" msg
  | e -> 
      printf "❌ Неожиданная ошибка: %s\n" (Printexc.to_string e)
