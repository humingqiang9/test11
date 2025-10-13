extension String {
    /// Reverses the string in place.
    mutating func reverse() {
        self = String(self.reversed())
    }

    /// Returns a new string with the characters in reverse order.
    func reversed() -> String {
        return String(self.reversed())
    }
}

// Example usage:
var myString = "hello"
print("Original: \(myString)") // Output: Original: hello

myString.reverse()
print("Reversed (in place): \(myString)") // Output: Reversed (in place): olleh

let anotherString = "world"
let reversedString = anotherString.reversed()
print("Original: \(anotherString), Reversed: \(reversedString)") // Output: Original: world, Reversed: dlrow
