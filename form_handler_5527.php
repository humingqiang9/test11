<?php
// Проверяем, был ли запрос методом POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Функция для фильтрации и очистки входных данных
    function sanitize_input($data) {
        $data = trim($data);
        $data = stripslashes($data);
        $data = htmlspecialchars($data);
        return $data;
    }

    // Определяем переменные и устанавливаем им пустые значения
    $name = $email = $comment = "";

    // Проверяем и sanitise'им данные, если они были отправлены
    if (isset($_POST["name"])) {
        $name = sanitize_input($_POST["name"]);
    }
    if (isset($_POST["email"])) {
        $email = sanitize_input($_POST["email"]);
    }
    if (isset($_POST["comment"])) {
        $comment = sanitize_input($_POST["comment"]);
    }

    // Здесь можно добавить дополнительную валидацию и логику обработки

    // Пример сохранения данных в файл
    $filename = 'form_data.txt';
    $data = "Имя: " . $name . "\nEmail: " . $email . "\nКомментарий: " . $comment . "\n---\n";
    file_put_contents($filename, $data, FILE_APPEND | LOCK_EX);

    // Сообщение об успешной отправке
    $success_message = "Спасибо, данные успешно сохранены!";
}
?>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Обработка формы</title>
</head>
<body>

<?php if (isset($success_message)): ?>
    <p style="color: green;"><?php echo $success_message; ?></p>
<?php endif; ?>

<form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
    <label for="name">Имя:</label><br>
    <input type="text" id="name" name="name" required><br><br>

    <label for="email">Email:</label><br>
    <input type="email" id="email" name="email" required><br><br>

    <label for="comment">Комментарий:</label><br>
    <textarea id="comment" name="comment" rows="5" cols="40" required></textarea><br><br>

    <input type="submit" value="Отправить">
</form>

</body>
</html>