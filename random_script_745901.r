# R script to create a bar plot

# Define data
categories <- c('A', 'B', 'C', 'D')
values <- c(10, 15, 8, 12)

# Create a bar plot
png(filename = "barplot.png", width = 480, height = 480)
barplot(values, 
        names.arg = categories,
        main = "Sample Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "lightblue",
        border = "black")
dev.off() # Close the PNG device