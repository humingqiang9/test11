# 创建一个 3x3 的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]
println("原始矩阵:")
display(matrix)
println()

# 计算转置矩阵
transposed_matrix = transpose(matrix)
# 或者使用简写: transposed_matrix = matrix'

println("转置矩阵:")
display(transposed_matrix)
println()
