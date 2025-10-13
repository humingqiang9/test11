<?php
// Обработчик формы, сохраненный в файл с случайным именем
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Пример обработки данных из формы
    $name = htmlspecialchars($_POST['name'] ?? '');
    $email = htmlspecialchars($_POST['email'] ?? '');

    echo "<h2>Полученные данные:</h2>";
    echo "<p><strong>Имя:</strong> " . $name . "</p>";
    echo "<p><strong>Email:</strong> " . $email . "</p>";
} else {
    echo "<p>Данные формы не были отправлены методом POST.</p>";
}
?>