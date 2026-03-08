(* Модель Атома *)
(* Путь: /home/yuri/workbench/polyatom_core/facets/ocaml_facet/src/atom.ml *)

type resource_map = (string * int) list

type t = {
  id : string;
  duration : int;
  dependencies : string list;
  resources : resource_map;
}

(* Конструктор *)
let create ~id ~duration = {
  id;
  duration;
  dependencies = [];
  resources = [];
}

(* Добавить зависимость (возвращает НОВЫЙ атом, неизменяемость) *)
let add_dependency atom dep_id = {
  atom with dependencies = dep_id :: atom.dependencies
}

(* Добавить ресурс *)
let add_resource atom name amount = {
  atom with resources = (name, amount) :: atom.resources
}

(* Проверка наличия зависимостей *)
let has_dependencies atom = 
  List.length atom.dependencies > 0

(* Для отладки *)
let to_string atom = 
  Printf.sprintf "Atom(%s, duration=%d, deps=%d)" 
    atom.id atom.duration (List.length atom.dependencies)
