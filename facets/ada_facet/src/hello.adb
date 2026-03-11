-- Ada: PolyAtom Core Facet
-- Путь: facets/ada_facet/src/hello.adb

with Ada.Text_IO; use Ada.Text_IO;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;

procedure Hello is
   type Atom is record
      Id : Unbounded_String;
      Duration : Natural;
   end record;
   
   Build_Core : Atom := (Id => To_Unbounded_String("build_core"), Duration => 10);
   
begin
   Put_Line("=== PolyAtom Core: Ada Facet ===");
   Put_Line("Hello from Ada!");
   Put_Line("Atom: " & To_String(Build_Core.Id) & " (" & Natural'Image(Build_Core.Duration) & "ms)");
end Hello;
