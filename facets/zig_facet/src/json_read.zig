// Zig: Чтение JSON от Racket
// Путь: facets/zig_facet/src/json_read.zig

const std = @import("std");

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    
    try stdout.print("=== PolyAtom Core: Zig JSON Reader ===\n", .{});
    
    // Читаем файл
    const file = try std.fs.cwd().openFile(
        "/home/yuri/workbench/polyatom_core/artifacts/atoms_data.json",
        .{}
    );
    defer file.close();
    
    const content = try file.readToEndAlloc(std.heap.page_allocator, 1024 * 1024);
    defer std.heap.page_allocator.free(content);
    
    try stdout.print("JSON прочитан ({d} байт)\n", .{content.len});
    try stdout.print("Первые 100 символов: {s}\n", .{content[0..@min(100, content.len)]});
    
    // Парсинг JSON (упрощённо - просто показываем что файл валиден)
    var json = try std.json.parseFromSlice(std.json.Value, std.heap.page_allocator, content, .{});
    defer json.deinit();
    
    const arr = json.value.array;
    try stdout.print("Атомов в JSON: {d}\n", .{arr.items.len});
    try stdout.print("✅ Zig JSON Reader работает!\n", .{});
}

