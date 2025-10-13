open System
open System.IO

// Функция для обработки списка чисел: вычисление суммы и произведения
let processNumbers numbers =
    let sum = List.sum numbers
    let product = List.fold (*) 1L numbers // Используем 1L для избежания переполнения int
    (sum, product)

[<EntryPoint>]
let main argv =
    // Пример списка чисел
    let numbers = [1; 2; 3; 4; 5]

    // Обработка
    let (sum, product) = processNumbers numbers

    // Вывод в консоль
    printfn "Numbers: %A" numbers
    printfn "Sum: %d" sum
    printfn "Product: %d" product

    // Генерация случайного имени файла
    let randomFileName = Path.GetRandomFileName() + ".txt"

    // Формирование строки результата
    let resultString = sprintf "Numbers: %A\nSum: %d\nProduct: %d" numbers sum product

    // Сохранение в файл
    File.WriteAllText(randomFileName, resultString)
    printfn "\nРезультаты сохранены в файл: %s" randomFileName

    0 // Код возврата