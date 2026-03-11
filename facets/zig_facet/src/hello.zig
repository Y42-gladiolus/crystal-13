// Zig: Hello World
// Путь: facets/zig_facet/src/hello.zig

const std = @import("std");

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    
    try stdout.print("=== PolyAtom Core: Zig Facet ===\n", .{});
    try stdout.print("Hello from Zig!\n", .{});
    
    // Простая структура атома
    const Atom = struct {
        id: []const u8,
        duration: u32,
    };
    
    const atom = Atom{
        .id = "build_core",
        .duration = 10,
    };
    
    try stdout.print("Atom: {s} ({d}ms)\n", .{ atom.id, atom.duration });
}

