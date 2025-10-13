# This is a sample Makefile for a C project
# It includes targets for compiling and cleaning the project

CC = gcc
CFLAGS = -Wall -g
OBJ = main.o utils.o
TARGET = myapp

# Default target
all: $(TARGET)

# Link the target executable
$(TARGET): $(OBJ)
	$(CC) -o $@ $^

# Compile .c files into .o files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean up build artifacts
clean:
	rm -f $(OBJ) $(TARGET)

# Rebuild everything
rebuild: clean all

.PHONY: all clean rebuild