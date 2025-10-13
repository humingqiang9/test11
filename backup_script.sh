#!/bin/bash

# Проверяем, передан ли аргумент
if [ $# -eq 0 ]; then
    echo "Ошибка: не указан файл для резервного копирования."
    echo "Использование: $0 <имя_файла>"
    exit 1
fi

# Оригинальный файл
original_file="$1"

# Проверяем, существует ли файл
if [ ! -f "$original_file" ]; then
    echo "Ошибка: файл $original_file не существует."
    exit 1
fi

# Генерируем случайное имя для резервной копии
backup_name="/tmp/backup_$(date +%s%N).bak"

# Создаем резервную копию
cp "$original_file" "$backup_name"

# Сообщаем пользователю о результате
if [ $? -eq 0 ]; then
    echo "Резервная копия файла $original_file создана: $backup_name"
else
    echo "Ошибка при создании резервной копии."
    exit 1
fi