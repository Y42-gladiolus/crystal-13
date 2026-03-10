(* Топологическая сортировка (алгоритм Кана) — ИСПРАВЛЕННАЯ ВЕРСИЯ *)
(* Путь: /home/yuri/workbench/polyatom_core/facets/ocaml_facet/src/topo_sort.ml *)

module StringMap = Map.Make(String)

type queue = string list

type state = {
  in_degree : int StringMap.t;
  reverse_edges : string list StringMap.t;  (* Кто зависит от данного атома *)
  queue : queue;
  result : string list;
}

let init_state atoms =
  let empty_map = StringMap.empty in
  
  (* Считаем входящие степени и строим обратные рёбра *)
  let (in_degree, reverse_edges) = 
    List.fold_left (fun (deg_map, rev_map) atom ->
      let deps = atom.Json_parser.dependencies in
      let atom_id = atom.Json_parser.id in
      
      (* Начальная степень = количество зависимостей *)
      let deg_map' = StringMap.add atom_id (List.length deps) deg_map in
      
      (* FIX: Для каждой зависимости: текущий атом зависит от неё *)
      (* Значит, в обратных рёбрах: зависимость -> [текущий атом] *)
      let rev_map' = List.fold_left (fun acc dep ->
        let dependents = match StringMap.find_opt dep acc with
          | Some lst -> atom_id :: lst  (* FIX: добавляем atom_id, не dep! *)
          | None -> [atom_id]
        in
        StringMap.add dep dependents acc
      ) rev_map deps in
      
      (deg_map', rev_map')
    ) (empty_map, empty_map) atoms
  in
  
  (* Начальная очередь: атомы без зависимостей *)
  let init_queue = 
    StringMap.fold (fun id deg acc ->
      if deg = 0 then id :: acc else acc
    ) in_degree []
  in
  
  {
    in_degree;
    reverse_edges;
    queue = init_queue;
    result = [];
  }

let step state =
  match state.queue with
  | [] -> None
  | current :: rest ->
      let result' = current :: state.result in
      
      let dependents = match StringMap.find_opt current state.reverse_edges with
        | Some lst -> lst
        | None -> []
      in
      
      let (in_degree', queue') = 
        List.fold_left (fun (deg_map, q) dep ->
          match StringMap.find_opt dep deg_map with
          | Some deg ->
              let new_deg = deg - 1 in
              let deg_map' = StringMap.add dep new_deg deg_map in
              if new_deg = 0 then (deg_map', dep :: q) else (deg_map', q)
          | None -> (deg_map, q)
        ) (state.in_degree, rest) dependents
      in
      
      Some {
        in_degree = in_degree';
        reverse_edges = state.reverse_edges;
        queue = queue';
        result = result';
      }

let rec run state =
  match step state with
  | None -> List.rev state.result
  | Some state' -> run state'

let sort atoms =
  let initial = init_state atoms in
  let result = run initial in
  if List.length result = List.length atoms then
    Ok result
  else
    let remaining = List.filter (fun atom ->
      not (List.mem atom.Json_parser.id result)
    ) atoms in
    Error (List.map (fun a -> a.Json_parser.id) remaining)
