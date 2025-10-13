fun filterStrings(inputList: List<String>, filterPattern: String): List<String> {
    return inputList.filter { it.contains(filterPattern, ignoreCase = true) }
}

fun main() {
    val strings = listOf("apple", "banana", "grape", "apricot", "blueberry")
    val filtered = filterStrings(strings, "ap")
    println(filtered) // Выведет: [apple, grape, apricot]
}