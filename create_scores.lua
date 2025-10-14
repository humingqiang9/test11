-- This script creates a Lua table for student scores, calculates the average, and prints the result.
-- The table and average will be saved to a randomly named .lua file as requested.

local student_scores = {
    Alice = 92,
    Bob = 85,
    Charlie = 78,
    Diana = 96,
    Edward = 88
}

local sum = 0
local count = 0
for name, score in pairs(student_scores) do
    sum = sum + score
    count = count + 1
end

local average = sum / count

-- Print the results to the console
print("Student Scores:")
for name, score in pairs(student_scores) do
    print("  " .. name .. ": " .. score)
end
print("Average Score: " .. average)

-- Helper function to serialize a simple table (only handles string/number key-value pairs)
function table_print(tbl)
    local result = "{\n"
    for k, v in pairs(tbl) do
        result = result .. string.format("    [\"%s\"] = %s,\n", k, tostring(v))
    end
    result = result .. "}"
    return result
end

-- Prepare the data to be saved
local file_content = string.format([[
-- Auto-generated student score data
local student_scores = %s
local average = %f
return { scores = student_scores, average = average }
]], table_print(student_scores), average)

-- Generate a random filename
local random_name = "scores_" .. math.random(10000, 99999) .. ".lua"

-- Write the data to the random file
local file = io.open(random_name, "w")
if file then
    file:write(file_content)
    file:close()
    print("Data saved to " .. random_name)
else
    print("Error: Could not write to file.")
end
