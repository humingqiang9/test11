//
//  String+Reverse.swift
//  This file was generated to add a 'reversed' method to the String type.
//

extension String {
    /// Returns a new string with the characters in reverse order.
    ///
    /// Example:
    ///     let original = "hello"
    ///     let reversedString = original.reversed()
    ///     print(reversedString) // Prints "olleh"
    ///
    func reversed() -> String {
        return String(self.reversed())
    }
}
