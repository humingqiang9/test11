fn main() {
    // --- Ownership Rules Demonstration ---

    // 1. Each value in Rust has a variable that's called its owner.
    // 2. There can only be one owner at a time.
    // 3. When the owner goes out of scope, the value will be dropped.

    // --- Example 1: Basic Ownership Transfer (Move Semantics) ---
    println!("--- Example 1: Ownership Transfer ---");
    {
        let s1 = String::from("hello"); // s1 owns the string "hello"
        println!("Initial owner s1: {}", s1);

        let s2 = s1; // Ownership of the string is moved from s1 to s2
        // s1 is no longer valid here and cannot be used (this would cause a compile-time error if uncommented)
        // println!("s1 after move: {}", s1); // <-- Error: value borrowed here after move
        println!("s1 moved to s2, value is: {}", s2);
    } // s2 goes out of scope and "hello" is dropped


    // --- Example 2: Cloning to Avoid Move ---
    println!("\n--- Example 2: Cloning to Avoid Move ---");
    {
        let s1 = String::from("world");
        println!("Initial owner s1: {}", s1);

        let s2 = s1.clone(); // A deep copy of the data is created, s2 gets its own ownership
        println!("s1 still owns its data: {}", s1);
        println!("s2 owns a clone of s1's data: {}", s2);
    } // s1 and s2 go out of scope and their data is dropped


    // --- Example 3: Ownership and Functions ---
    println!("\n--- Example 3: Ownership and Functions ---");
    {
        let s = String::from("hello"); // s comes into scope
        println!("String before function call: {}", s);

        takes_ownership(s); // s's value moves into the function and is no longer valid here
        // println!("String after function call: {}", s); // <-- Error: value borrowed here after move

        let x = 5; // x comes into scope (i32 is Copy, so no move occurs)
        println!("Integer before function call: {}", x);

        makes_copy(x); // x would move into the function, but i32 is Copy, so x is still valid
        println!("Integer after function call: {}", x);
    } // x goes out of scope, then s would go out of scope if it were still valid


    // --- Example 4: Returning Values and Scope ---
    println!("\n--- Example 4: Returning Values and Scope ---");
    {
        let s1 = gives_ownership(); // gives_ownership moves its return value into s1
        println!("Value returned to s1: {}", s1);

        let s2 = String::from("from main"); // s2 comes into scope
        println!("Initial value in s2: {}", s2);

        let s3 = takes_and_gives_back(s2); // s2 is moved into takes_and_gives_back,
                                          // which also moves its return value into s3
        // s2 is no longer valid here
        println!("Value returned to s3 (originally from s2): {}", s3);
    } // s1, s3 go out of scope and are dropped. s2 was already moved, so it's not dropped here.
}

// This function takes ownership of a String value
fn takes_ownership(some_string: String) {
    println!("  Inside takes_ownership, received string: {}", some_string);
    // some_string goes out of scope and is dropped here
}

// This function receives a Copy of an i32 value
fn makes_copy(some_integer: i32) {
    println!("  Inside makes_copy, received integer: {}", some_integer);
    // some_integer goes out of scope, but nothing happens because i32 is Copy
}

// This function gives back ownership of a new String
fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string // some_string is returned and moves out to the calling function
}

// This function takes ownership of a String and returns it
fn takes_and_gives_back(a_string: String) -> String {
    println!("  Inside takes_and_gives_back, received and returning: {}", a_string);
    a_string // a_string is returned and moves out to the calling function
}