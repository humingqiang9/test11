<?php
// Проверяем, был ли запрос отправлен методом POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Функция для фильтрации и экранирования данных
    function sanitize_input($data) {
        $data = trim($data); // Удаляем пробелы в начале и конце
        $data = stripslashes($data); // Удаляем экранирующие слэши
        $data = htmlspecialchars($data); // Преобразуем специальные символы HTML
        return $data;
    }

    // Получаем и обрабатываем данные из формы
    $name = sanitize_input($_POST["name"] ?? "");
    $email = sanitize_input($_POST["email"] ?? "");
    $message = sanitize_input($_POST["message"] ?? "");

    // Простая валидация (например, проверка на пустоту)
    $errors = [];
    if (empty($name)) {
        $errors[] = "Имя обязательно.";
    }
    if (empty($email)) {
        $errors[] = "Email обязателен.";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Неверный формат email.";
    }
    if (empty($message)) {
        $errors[] = "Сообщение обязательно.";
    }

    // Если есть ошибки, выводим их
    if (!empty($errors)) {
        echo "<h2>Ошибки валидации:</h2>";
        foreach ($errors as $error) {
            echo "<p style='color:red;'>" . $error . "</p>";
        }
        echo "<a href='javascript:history.back()'>Вернуться к форме</a>";
    } else {
        // Если валидация пройдена, сохраняем данные
        // В данном примере данные записываются в текстовый файл
        $filename = "form_submissions.txt";
        $data = "Имя: " . $name . "\n";
        $data .= "Email: " . $email . "\n";
        $data .= "Сообщение: " . $message . "\n";
        $data .= "Дата: " . date("Y-m-d H:i:s") . "\n";
        $data .= "-------------------------\n";

        // Открываем файл для дозаписи и записываем данные
        file_put_contents($filename, $data, FILE_APPEND | LOCK_EX);

        // Выводим сообщение об успешной отправке
        echo "<h2>Форма успешно отправлена!</h2>";
        echo "<p>Спасибо, " . $name . ", ваше сообщение получено.</p>";
    }
} else {
    // Если запрос не POST, перенаправляем или выводим сообщение
    echo "<p>Для отправки формы используйте метод POST.</p>";
}
?>