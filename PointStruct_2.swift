struct Point {
    var x: Double
    var y: Double
}

// Пример использования
let point1 = Point(x: 1.5, y: 2.7)
let point2 = Point(x: -3.0, y: 4.2)

print("Точка 1: (\(point1.x), \(point1.y))")
print("Точка 2: (\(point2.x), \(point2.y))")

// Функция для вычисления расстояния между двумя точками
func distance(from point1: Point, to point2: Point) -> Double {
    let dx = point2.x - point1.x
    let dy = point2.y - point1.y
    return (dx * dx + dy * dy).squareRoot()
}

print("Расстояние между точкой 1 и точкой 2: \(distance(from: point1, to: point2))")