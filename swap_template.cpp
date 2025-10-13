#include <iostream>
#include <fstream>
#include <string>
#include <random>

// 模板函数：交换两个变量的值
template<typename T>
void mySwap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 将交换后的值写入一个随机命名的文件
template<typename T>
void writeSwapToFile(T& a, T& b, const std::string& type_name) {
    // 生成随机文件名
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    int random_num = dis(gen);
    std::string filename = "swap_" + type_name + "_" + std::to_string(random_num) + ".txt";

    // 执行交换
    mySwap(a, b);

    // 写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swapping:\n";
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file.close();
        std::cout << "Swapped values saved to " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

int main() {
    // 示例：交换两个整数
    int x = 10;
    int y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    writeSwapToFile(x, y, "int");
    std::cout << "After swap function (values are swapped inside the function): x = " << x << ", y = " << y << std::endl;

    // 示例：交换两个字符串
    std::string s1 = "Hello";
    std::string s2 = "World";
    std::cout << "Before swap: s1 = " << s1 << ", s2 = " << s2 << std::endl;
    writeSwapToFile(s1, s2, "string");
    std::cout << "After swap function (values are swapped inside the function): s1 = " << s1 << ", s2 = " << s2 << std::endl;

    return 0;
}