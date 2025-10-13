#include <iostream>
#include <fstream>
#include <string>
#include <random>

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    return "swap_output_" + std::to_string(dis(gen)) + extension;
}

int main() {
    // 示例：交换整数
    int x = 5;
    int y = 10;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    swap(x, y);
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl;

    // 示例：交换字符串
    std::string str1 = "Hello";
    std::string str2 = "World";
    std::cout << "交换前: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    swap(str1, str2);
    std::cout << "交换后: str1 = " << str1 << ", str2 = " << str2 << std::endl;

    // 将结果保存到随机命名的文件中
    std::string filename = generateRandomFileName(".txt");
    std::ofstream outFile(filename);
    if (outFile.is_open()) {
        outFile << "交换后的值:\n";
        outFile << "x = " << x << "\n";
        outFile << "y = " << y << "\n";
        outFile << "str1 = " << str1 << "\n";
        outFile << "str2 = " << str2 << "\n";
        outFile.close();
        std::cout << "结果已保存到文件: " << filename << std::endl;
    } else {
        std::cerr << "无法创建输出文件!" << std::endl;
    }

    return 0;
}