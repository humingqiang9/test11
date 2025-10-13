// This file demonstrates a basic Kotlin coroutine performing a network request.
// Note: This is example code and requires a Kotlin environment with Ktor or similar library to run.

import kotlinx.coroutines.*

fun main() = runBlocking {
    // Simulate a network request using delay
    println("Initiating network request...")
    val result = async {
        delay(1000) // Simulate network delay
        "Response from network call"
    }
    println(result.await())
    println("Network request completed.")
}
