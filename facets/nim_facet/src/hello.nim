# Nim: Hello World
# Путь: facets/nim_facet/src/hello.nim

type
  Atom = object
    id: string
    duration: int

var atom = Atom(id: "build_core", duration: 10)

echo "=== PolyAtom Core: Nim Facet ==="
echo "Hello from Nim!"
echo "Atom: ", atom.id, " (", atom.duration, "ms)"
