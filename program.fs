open System
open System.IO

// Функция для обработки списка чисел
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x > 0)  // Оставить только положительные
    |> List.map (fun x -> x * x)     // Возвести в квадрат
    |> List.sort                     // Отсортировать по возрастанию

[<EntryPoint>]
let main argv =
    let inputNumbers = [ -2; 5; -1; 8; 3; 0; 10; -5; 7 ]
    let processedNumbers = processNumbers inputNumbers

    printfn "Исходный список: %A" inputNumbers
    printfn "Обработанный список: %A" processedNumbers

    // Генерация случайного имени файла
    let random = Random()
    let fileName = sprintf "output_%d.txt" (random.Next(1000, 9999))

    // Сохранение результата в файл
    File.WriteAllText(fileName, sprintf "Обработанный список: %A" processedNumbers)
    printfn "Результат сохранен в файл: %s" fileName

    0 // Возврат кода завершения