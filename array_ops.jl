# array_ops.jl
# This script performs basic array operations like sum and mean.

# Define a sample array
numbers = [10, 20, 30, 40, 50]

# Calculate the sum
total_sum = sum(numbers)
println("Sum of the array: ", total_sum)

# Calculate the mean
average = mean(numbers)
println("Mean of the array: ", average)

# Perform operations on a different array
another_array = [1.5, 2.7, 3.2, 4.8]
println("\nAnother array: ", another_array)
println("Sum: ", sum(another_array))
println("Mean: ", mean(another_array))