// Замыкание Groovy для фильтрации списка
// Фильтрует, оставляя только четные числа
def filterEvenNumbers = { list ->
    return list.findAll { it % 2 == 0 }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterEvenNumbers(numbers)

println "Original list: $numbers"
println "Filtered list (even numbers only): $evenNumbers"

// Фильтрация строк по длине
def filterByLength = { list, minLength ->
    return list.findAll { it.length() >= minLength }
}

def words = ["apple", "hi", "banana", "a", "world"]
def longWords = filterByLength(words, 4)

println "Original list: $words"
println "Filtered list (words with length >= 4): $longWords"
