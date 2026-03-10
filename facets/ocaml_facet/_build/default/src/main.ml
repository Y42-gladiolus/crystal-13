(* PolyAtom Core: OCaml Integration *)
open Printf

let () =
  printf "=== PolyAtom Core: OCaml Integration ===\n";
  
  let filepath = "/home/yuri/workbench/polyatom_core/artifacts/atoms_data.json" in
  printf "Читаем: %s\n" filepath;
  
  try
    (* Загружаем атомы через парсер *)
    let atoms = Json_parser.load_atoms filepath in
    printf "✅ Загружено атомов: %d\n\n" (List.length atoms);
    
    (* Выводим каждый атом *)
    printf "Атомы:\n";
    List.iter (fun atom ->
      printf "  • %s (duration: %d, deps: [%s])\n"
        atom.Json_parser.id
        atom.Json_parser.duration
        (String.concat ", " atom.Json_parser.dependencies)
    ) atoms;
    
    printf "\n✅ OCaml интеграция успешна!\n"
    
  with
  | Yojson.Json_error msg -> 
      printf "❌ JSON ошибка: %s\n" msg
  | Failure msg -> 
      printf "❌ Ошибка парсинга: %s\n" msg
  | e -> 
      printf "❌ Неожиданная ошибка: %s\n" (Printexc.to_string e)
