# 创建示例数据
categories <- c("A", "B", "C", "D")
values <- c(10, 15, 8, 12)

# 绘制柱状图
barplot(values, 
        names.arg = categories,
        main = "示例柱状图",
        xlab = "类别",
        ylab = "数值",
        col = "skyblue",
        border = "black")

# 打印数据信息
print("柱状图数据:")
print(data.frame(类别 = categories, 数值 = values))