const std = @import("std");

// Определяем структуру Point
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр структуры Point
    const my_point = Point{ .x = 10.5, .y = -3.2 };

    // Открываем файл для записи (можно использовать любое имя, например, "point_output.json")
    var file = try std.fs.cwd().createFile("point_output.json", .{});

    // Не забываем закрыть файл
    defer file.close();

    // Получаем обработчик для записи
    const writer = file.writer();

    // Сериализуем структуру в JSON и записываем в файл
    try std.json.stringify(my_point, .{}, writer);
}