# 生成柱状图并保存的R脚本

# 定义数据
categories <- c("A", "B", "C", "D")
values <- c(10, 25, 15, 30)

# 创建一个基本的柱状图
barplot(values, 
        names.arg = categories,
        main = "示例柱状图",
        xlab = "类别",
        ylab = "数值",
        col = "skyblue",
        border = "black")

# 将图形保存为PNG文件
png("barplot_output.png")
barplot(values, 
        names.arg = categories,
        main = "示例柱状图",
        xlab = "类别",
        ylab = "数值",
        col = "skyblue",
        border = "black")
dev.off() # 关闭图形设备

cat("柱状图已保存为 'barplot_output.png'\n")