(* PolyAtom Core - OCaml Facet *)
(* Путь: /home/yuri/workbench/polyatom_core/facets/ocaml_facet/src/main.ml *)

open Printf

let () =
  printf "=== PolyAtom Core: OCaml Facet ===\n";
  
  let graph0 = Graph.empty in
  
  (* Создаем атомы *)
  let atom_a = Atom.create ~id:"build_core" ~duration:10 in
  let atom_b = Atom.create ~id:"compile_libs" ~duration:5 
    |> Atom.add_dependency "build_core" in
  let atom_c = Atom.create ~id:"run_tests" ~duration:8 
    |> Atom.add_dependency "build_core" in
  let atom_d = Atom.create ~id:"deploy" ~duration:3 
    |> Atom.add_dependency "compile_libs"
    |> Atom.add_dependency "run_tests" in
  
  (* Добавляем в граф *)
  let graph1 = match Graph.add_atom graph0 atom_a with
    | Ok g -> g | Error e -> failwith "Atom A error" in
  let graph2 = match Graph.add_atom graph1 atom_b with
    | Ok g -> g | Error e -> failwith "Atom B error" in
  let graph3 = match Graph.add_atom graph2 atom_c with
    | Ok g -> g | Error e -> failwith "Atom C error" in
  let graph4 = match Graph.add_atom graph3 atom_d with
    | Ok g -> g | Error e -> failwith "Atom D error" in
  
  (* Добавляем ребра *)
  let graph5 = match Graph.add_edge graph4 "compile_libs" "build_core" with
    | Ok g -> g | Error e -> failwith "Edge B-A error" in
  let graph6 = match Graph.add_edge graph5 "run_tests" "build_core" with
    | Ok g -> g | Error e -> failwith "Edge C-A error" in
  let graph7 = match Graph.add_edge graph6 "deploy" "compile_libs" with
    | Ok g -> g | Error e -> failwith "Edge D-B error" in
  let graph8 = match Graph.add_edge graph7 "deploy" "run_tests" with
    | Ok g -> g | Error e -> failwith "Edge D-C error" in
  
  printf "Атомов в графе: %d\n" (Graph.length graph8);
  
  (* Сортировка *)
  match Graph.topological_sort graph8 with
  | Ok order ->
      printf "Порядок выполнения:\n";
      List.iteri (fun i id -> printf "  %d. %s\n" (i + 1) id) order
  | Error (Graph.CycleDetected ids) ->
      printf "Обнаружен цикл в атомах: %s\n" (String.concat ", " ids)
  | Error (Graph.AtomNotFound id) ->
      printf "Атом не найден: %s\n" id
