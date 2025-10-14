<?php
// Проверяем, была ли форма отправлена методом POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Пример обработки данных из формы
    $name = htmlspecialchars($_POST["name"] ?? "");
    $email = htmlspecialchars($_POST["email"] ?? "");
    $message = htmlspecialchars($_POST["message"] ?? "");

    // Выводим полученные данные (в реальном приложении их нужно валидировать и сохранять в БД)
    echo "<h1>Спасибо за ваше сообщение!</h1>";
    echo "<p><strong>Имя:</strong> $name</p>";
    echo "<p><strong>Email:</strong> $email</p>";
    echo "<p><strong>Сообщение:</strong> $message</p>";

    // Пример сохранения в файл (в реальном приложении используйте БД)
    $log_entry = date("Y-m-d H:i:s") . " | $name | $email | $message\n";
    file_put_contents("form_submissions.log", $log_entry, FILE_APPEND | LOCK_EX);
} else {
    // Если форма не отправлена, выводим HTML форму
    echo "
    <form method=\"post\" action=\"$_SERVER[PHP_SELF]\">
        <label for=\"name\">Имя:</label>
        <input type=\"text\" id=\"name\" name=\"name\" required><br><br>

        <label for=\"email\">Email:</label>
        <input type=\"email\" id=\"email\" name=\"email\" required><br><br>

        <label for=\"message\">Сообщение:</label>
        <textarea id=\"message\" name=\"message\" required></textarea><br><br>

        <input type=\"submit\" value=\"Отправить\">
    </form>
    ";
}
?>