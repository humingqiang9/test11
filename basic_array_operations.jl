# Julia script for basic array operations

# Function to calculate the sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate the mean of an array
function calculate_mean(arr)
    if length(arr) == 0
        return 0.0  # Handle empty array case
    end
    return sum(arr) / length(arr)
end

# Example array
numbers = [10, 20, 30, 40, 50]

# Perform operations
total_sum = calculate_sum(numbers)
average = calculate_mean(numbers)

# Print results
println("Array: ", numbers)
println("Sum: ", total_sum)
println("Mean: ", average)
