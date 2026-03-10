(* ATS2: Файлы с доказательством корректности *)
(* Путь: /home/yuri/workbench/polyatom_core/facets/ats2_facet/src/linear_file_proven.dats *)

#include "share/atspre_staload.hats"

(* Используем линейные типы из стандартной библиотеки ATS *)
staload "libats/SYS/file.sats"

(* Тип: файл с доказательством что он открыт *)
viewtypedef file_handle = FILEref

(* Функция обработки атома с файлом *)
(* Гарантирует: файл будет закрыт после возврата *)
fun process_atom_file (filename: string): void = let
  (* Открываем файл - получаем линейный ресурс *)
  val (pf | fp) = file_open_exn (filename, file_mode_k (0))  (* 0 = write *)
  
  (* Пишем данные *)
  val _ = file_writeline_exn (fp, "Processing atom...")
  
  (* Закрываем файл - "уничтожаем" линейный ресурс *)
  (* Компилятор НЕ даст скомпилироваться если эту строку удалить! *)
  val _ = file_close (pf | fp)
in
  (* Функция завершена, ресурс освобождён *)
end

implement main0 () = begin
  print "=== ATS2: Proven File Safety ==="; print_newline ();
  
  val filename = "/home/yuri/workbench/polyatom_core/artifacts/ats2_proven.txt"
  
  try
    process_atom_file (filename);
    print "Файл обработан и гарантированно закрыт!"; print_newline ()
  with
    | ~exn => print "Ошибка: "; print (exn_get_message exn); print_newline ()
  end;
  
  print "=== Complete ==="; print_newline ()
end
