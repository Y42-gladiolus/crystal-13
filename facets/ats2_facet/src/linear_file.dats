(* ATS2: Линейные типы для управления файлами *)
(* Путь: /home/yuri/workbench/polyatom_core/facets/ats2_facet/src/linear_file.dats *)

#include "share/atspre_staload.hats"

(* Линейный тип: файл должен быть закрыт *)
viewtypedef file_v (l:addr) = file@ (l)

(* Открытие файла возвращает линейный ресурс *)
fun fopen_linear (name: string): [l:addr] (file_v (l) | ptr l) =
  $extfcall (ptr l, "fopen", name, "r")

(* Закрытие файла "уничтожает" линейный ресурс *)
fun fclose_linear {l:addr} (pf: file_v (l) | p: ptr l): void =
  $extfcall_void (fclose, p)

(* Пример использования: компилятор не даст забыть закрыть файл *)
implement main0 () = begin
  val (pf | p) = fopen_linear "test.txt"
  // ... работа с файлом ...
  fclose_linear (pf | p)  // Обязательно!
end
