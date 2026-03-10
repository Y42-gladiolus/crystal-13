(* JSON Parser для OCaml *)
(* Путь: /home/yuri/workbench/polyatom_core/facets/ocaml_facet/src/json_parser.ml *)

open Yojson.Basic.Util

(* Тип атома для парсинга *)
type atom = {
  id : string;
  duration : int;
  dependencies : string list;
}

(* Парсинг одного атома из JSON *)
let parse_atom json = {
  id = json |> member "id" |> to_string;
  duration = json |> member "duration" |> to_int;
  (* FIX: используем List.map явно для конвертации списка JSON в список строк *)
  dependencies = json |> member "dependencies" |> to_list |> List.map to_string;
}

(* Загрузка списка атомов из файла *)
let load_atoms filepath =
  let json = Yojson.Basic.from_file filepath in
  json |> to_list |> List.map parse_atom
