(* Топологическая сортировка (алгоритм Кана) *)
(* Путь: /home/yuri/workbench/polyatom_core/facets/ocaml_facet/src/topo_sort.ml *)

module StringMap = Map.Make(String)
module StringSet = Set.Make(String)

(* Тип для очереди: используем список как deque для простоты *)
type queue = string list

(* Состояние алгоритма *)
type state = {
  in_degree : int StringMap.t;           (* Количество незавершённых зависимостей *)
  reverse_edges : string list StringMap.t; (* Кто зависит от данного атома *)
  queue : queue;                          /* Атомы, готовые к выполнению */
  result : string list;                   /* Итоговый порядок */
}

(* Инициализация состояния из списка атомов *)
let init_state atoms =
  let empty_map = StringMap.empty in
  let empty_rev = StringMap.empty in
  
  (* Считаем входящие степени и строим обратные рёбра *)
  let (in_degree, reverse_edges) = 
    List.fold_left (fun (deg_map, rev_map) atom ->
      let deps = atom.Json_parser.dependencies in
      (* Начальная степень = количество зависимостей *)
      let deg_map' = StringMap.add atom.Json_parser.id (List.length deps) deg_map in
      (* Для каждой зависимости: этот атом зависит от неё *)
      let rev_map' = List.fold_left (fun acc dep ->
        let dependents = match StringMap.find_opt dep acc with
          | Some lst -> dep :: lst  (* Добавляем в голову списка *)
          | None -> [dep]
        in
        StringMap.add dep dependents acc
      ) rev_map deps in
      (deg_map', rev_map')
    ) (empty_map, empty_rev) atoms
  in
  
  (* Начальная очередь: атомы без зависимостей *)
  let init_queue = 
    StringMap.fold (fun id deg acc ->
      if deg = 0 then id :: acc else acc
    ) in_degree []
  in
  
  {
    in_degree;
    reverse_edges = reverse_edges;  (* Уже построены выше *)
    queue = init_queue;
    result = [];
  }

(* Один шаг алгоритма: обработать один атом из очереди *)
let step state =
  match state.queue with
  | [] -> None  (* Очередь пуста *)
  | current :: rest ->
      (* Добавляем текущий атом в результат *)
      let result' = current :: state.result in
      
      (* Находим всех, кто зависит от текущего *)
      let dependents = match StringMap.find_opt current state.reverse_edges with
        | Some lst -> lst
        | None -> []
      in
      
      (* Уменьшаем степень для зависимых и добавляем готовых в очередь *)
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

(* Основной цикл: пока есть очередь, делаем шаги *)
let rec run state =
  match step state with
  | None -> List.rev state.result  (* Реверсим, так как добавляли в голову *)
  | Some state' -> run state'

(* Публичная функция: сортировка списка атомов *)
let sort atoms =
  let initial = init_state atoms in
  let result = run initial in
  (* Проверка на циклы: если не все атомы в результате — есть цикл *)
  if List.length result = List.length atoms then
    Ok result
  else
    let remaining = List.filter (fun atom ->
      not (List.mem atom.Json_parser.id result)
    ) atoms in
    Error (List.map (fun a -> a.Json_parser.id) remaining)
