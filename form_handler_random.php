<?php
// Проверяем, был ли запрос методом POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Получаем данные из формы
    $name = $_POST['name'] ?? '';
    $email = $_POST['email'] ?? '';

    // Простая валидация (можно расширить)
    if (!empty($name) && !empty($email)) {
        // Здесь может быть логика сохранения в базу данных
        // Для примера, просто выводим полученные данные
        echo "Данные успешно получены!<br>";
        echo "Имя: " . htmlspecialchars($name) . "<br>";
        echo "Email: " . htmlspecialchars($email) . "<br>";
    } else {
        echo "Пожалуйста, заполните все поля формы.";
    }
} else {
    // Если запрос не POST, перенаправляем или показываем сообщение
    http_response_code(405);
    echo "Метод не разрешен.";
}
?>