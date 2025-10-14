# This is a simple Makefile to compile and clean a C project.
# It assumes a single source file named main.c and an output executable named my_program.

CC = gcc
CFLAGS = -Wall -g # Include warnings and debug info by default
TARGET = my_program
SOURCES = main.c
OBJECTS = $(SOURCES:.c=.o)

# The 'all' target is the default goal if 'make' is called without arguments.
# It depends on the final executable target.
all: $(TARGET)

# This is the target to build the executable.
# It links the object files (specified by the $(OBJECTS) variable) into the final program.
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# This pattern rule tells make how to build an object file (.o) from a C source file (.c).
# $< is the first prerequisite (the .c file), $@ is the target (the .o file).
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# The 'clean' target removes all generated files (object files and the executable).
clean:
	rm -f $(OBJECTS) $(TARGET)

# The 'help' target prints out the available targets.
help:
	@echo "Available targets:"
	@echo "  all   - Build the executable (default)"
	@echo "  clean - Remove generated files"
	@echo "  help  - Show this help message"

# Declare 'all', 'clean', and 'help' as phony targets.
# A phony target is one that is not a file. This prevents make from trying to find a file named 'clean'.
.PHONY: all clean help