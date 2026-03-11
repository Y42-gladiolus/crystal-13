(* Граф зависимостей *)
(* Путь: /home/yuri/workbench/polyatom_core/facets/ocaml_facet/src/graph.ml *)

module StringMap = Map.Make(String)

type t = {
  atoms : Atom.t StringMap.t;
  edges : string list StringMap.t; (* кто от кого зависит *)
  reverse_edges : string list StringMap.t; (* кто зависит от кого *)
}

type error = 
  | CycleDetected of string list
  | AtomNotFound of string

type 'a result = ('a, error) Result.t

(* Пустой граф *)
let empty = {
  atoms = StringMap.empty;
  edges = StringMap.empty;
  reverse_edges = StringMap.empty;
}

(* Добавить атом *)
let add_atom graph atom = 
  let id = atom.Atom.id in
  if StringMap.mem id graph.atoms then
    Result.Error (AtomNotFound id)
  else
    let new_graph = {
      atoms = StringMap.add id atom graph.atoms;
      edges = StringMap.add id [] graph.edges;
      reverse_edges = StringMap.add id [] graph.reverse_edges;
    } in
    Result.Ok new_graph

(* Добавить ребро: from зависит от to *)
let add_edge graph from_id to_id =
  if not (StringMap.mem from_id graph.atoms) || 
     not (StringMap.mem to_id graph.atoms) then
    Result.Error (AtomNotFound from_id)
  else
    let update_list key value map = 
      match StringMap.find_opt key map with
      | Some lst -> StringMap.add key (value :: lst) map
      | None -> StringMap.add key [value] map
    in
    let new_edges = update_list from_id to_id graph.edges in
    let new_reverse = update_list to_id from_id graph.reverse_edges in
    Result.Ok { graph with edges = new_edges; reverse_edges = new_reverse }

(* Топологическая сортировка - алгоритм Кана *)
let topological_sort graph =
  let module Q = struct
    type t = string list
    let empty = []
    let is_empty q = q = []
    let push q item = item :: q
    let pop q = 
      match q with
      | [] -> None, []
      | x :: xs -> Some x, xs
  end in
  
  (* Вычисляем входящие степени *)
  let in_degree = StringMap.fold 
    (fun id _ acc -> 
       let deps = match StringMap.find_opt id graph.edges with
         | Some lst -> List.length lst
         | None -> 0 in
       StringMap.add id deps acc)
    graph.atoms StringMap.empty
  in
  
  (* Рекурсивная обработка очереди *)
  let rec process queue result in_deg edges rev_edges =
    if Q.is_empty queue then
      if List.length result = StringMap.length graph.atoms then
        Result.Ok (List.rev result)
      else
        let remaining = StringMap.fold 
          (fun id _ acc -> if List.mem id result then acc else id :: acc)
          graph.atoms [] in
        Result.Error (CycleDetected remaining)
    else
      let current_opt, queue_rest = Q.pop queue in
      match current_opt with
      | None -> Result.Ok (List.rev result)
      | Some current ->
          let new_result = current :: result in
          (* Находим всех, кто зависит от текущего *)
          let dependents = match StringMap.find_opt current rev_edges with
            | Some lst -> lst
            | None -> [] in
          (* Обновляем степени *)
          let new_in_deg = List.fold_left 
            (fun acc dep -> 
               match StringMap.find_opt dep acc with
               | Some deg -> StringMap.add dep (deg - 1) acc
               | None -> acc)
            in_deg dependents in
          (* Добавляем в очередь те, у которых степень 0 *)
          let new_queue = List.fold_left
            (fun q dep -> 
               match StringMap.find_opt dep new_in_deg with
               | Some 0 -> Q.push q dep
               | _ -> q)
            queue_rest dependents in
          process new_queue new_result new_in_deg edges rev_edges
  in
  
  (* Начальная очередь - атомы без зависимостей *)
  let init_queue = StringMap.fold 
    (fun id deg q -> if deg = 0 then Q.push q id else q)
    in_degree Q.empty
  in
  
  process init_queue [] in_degree graph.edges graph.reverse_edges

(* Количество атомов *)
let length graph = StringMap.length graph.atoms
