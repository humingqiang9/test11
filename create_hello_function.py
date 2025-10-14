import random
import string
import os

def generate_random_filename(length=10, extension='.py'):
    """Генерирует случайное имя файла."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length)) + extension

def print_hello():
    """Функция, которая печатает 'Привет, мир!'."""
    print('Привет, мир!')

# Генерируем случайное имя файла
filename = generate_random_filename()

# Текст функции для записи в файл
function_code = """def print_hello():
    print('Привет, мир!')

if __name__ == '__main__':
    print_hello()
"""

# Записываем код функции в файл
with open(filename, 'w', encoding='utf-8') as f:
    f.write(function_code)

print(f"Файл с функцией создан: {os.path.abspath(filename)}")