#!/usr/bin/env python3
"""
Функция, имитирующая поведение функции mean() в MATLAB.
Принимает список или кортеж чисел и возвращает их среднее значение.
"""


def matlab_mean(data):
    """
    Вычисляет среднее значение элементов в списке или кортеже.

    Args:
        data: Список или кортеж чисел.

    Returns:
        Среднее значение элементов.
    """
    if not data:
        raise ValueError("Список данных пуст.")
    return sum(data) / len(data)


# Пример использования
if __name__ == "__main__":
    test_data = [1, 2, 3, 4, 5]
    result = matlab_mean(test_data)
    print(f"Среднее значение {test_data} равно {result}")