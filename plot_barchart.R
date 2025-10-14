# 创建示例数据
categories <- c("A", "B", "C", "D", "E")
values <- c(23, 45, 56, 78, 32)

# 绘制柱状图
barplot(values, 
        names.arg = categories,
        main = "示例柱状图",
        xlab = "类别",
        ylab = "值",
        col = "skyblue",
        border = "black")

# 添加数值标签
text(x = barplot(values, names.arg = categories, plot = FALSE), y = values, labels = values, pos = 3, cex = 0.8)