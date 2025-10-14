//
//  StringExtension.swift
//  This file contains an extension for the String type to add a reverse method.
//

extension String {
    /// Returns a new string with the characters in reverse order.
    func reversed() -> String {
        return String(self.reversed())
    }
}