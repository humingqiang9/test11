#include <iostream>
#include <fstream>
#include <string>
#include <cstdlib> // For rand()

// Template function to swap two values
template<typename T>
void mySwap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

int main() {
    // Example usage with integers
    int x = 10;
    int y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    mySwap(x, y);
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;

    // Example usage with doubles
    double a = 5.5;
    double b = 3.3;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    mySwap(a, b);
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl;

    // Generate a random filename
    std::string filename = "swap_output_" + std::to_string(rand() % 10000) + ".txt";
    std::cout << "Writing results to file: " << filename << std::endl;

    // Open the file for writing
    std::ofstream outFile(filename);
    if (!outFile.is_open()) {
        std::cerr << "Error opening file for writing!" << std::endl;
        return 1;
    }

    // Write the swapped values to the file
    outFile << "Swapped integer values: x = " << x << ", y = " << y << std::endl;
    outFile << "Swapped double values: a = " << a << ", b = " << b << std::endl;

    // Close the file
    outFile.close();
    std::cout << "Values written to file successfully." << std::endl;

    return 0;
}