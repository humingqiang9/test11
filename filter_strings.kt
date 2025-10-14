fun filterStrings(list: List<String>, minLength: Int = 0, maxLength: Int = Int.MAX_VALUE, contains: String? = null): List<String> {
    return list.filter { str ->
        // Check length constraints
        if (str.length < minLength || str.length > maxLength) {
            return@filter false
        }
        // Check if it contains a specific substring, if provided
        if (contains != null && !str.contains(contains)) {
            return@filter false
        }
        // If all checks pass, include the string
        true
    }
}

fun main() {
    val strings = listOf("apple", "banana", "cherry", "date", "elderberry")
    val filtered = filterStrings(strings, minLength = 5, contains = "a")
    println(filtered) // Output: [banana]
}