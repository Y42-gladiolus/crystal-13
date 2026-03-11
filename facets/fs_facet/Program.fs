// F#: PolyAtom Core Facet
type Atom = { Id: string; Duration: int }
let buildCore = { Id = "build_core"; Duration = 10 }
[<EntryPoint>]
let main argv =
    printfn "=== PolyAtom Core: F# Facet ==="
    printfn "Hello from F#!"
    printfn "Atom: %s (%dms)" buildCore.Id buildCore.Duration
    0
