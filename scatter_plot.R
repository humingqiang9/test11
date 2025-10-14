#!/usr/bin/env Rscript

# Загрузка необходимых библиотек (если потребуется ggplot2)
# library(ggplot2)

# Генерация случайных данных
set.seed(42)  # Для воспроизводимости результатов
n_points <- 100
x <- rnorm(n_points)
y <- 2 * x + rnorm(n_points, sd = 0.5)  # y линейно зависит от x с добавлением шума

# Создание диаграммы рассеяния
plot_title <- "Scatter Plot of X vs Y"
plot(x, y, main = plot_title, xlab = "X Variable", ylab = "Y Variable", pch = 19, col = "blue")

# Генерация случайного имени файла
random_filename <- paste0(sample(c(letters, 0:9), 10), collapse = "")
plot_filename <- paste0("/workspace/", random_filename, ".png")

# Сохранение диаграммы в файл
png(filename = plot_filename)
plot(x, y, main = plot_title, xlab = "X Variable", ylab = "Y Variable", pch = 19, col = "blue")
dev.off()

cat("Scatter plot saved to:", plot_filename, "\n")