# array_operations.jl
# This script performs basic array operations like sum and mean.

# Define a sample array
arr = [10, 20, 30, 40, 50]

println("Original Array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of the array: ", sum_result)

# Calculate the mean of the array
mean_result = sum_result / length(arr) # Manual calculation
# Alternatively, you can use the built-in `mean` function from the Statistics package:
# using Statistics
# mean_result = mean(arr)
println("Mean of the array (calculated): ", mean_result)
