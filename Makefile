# This is a simple Makefile to demonstrate compile and clean targets.
# It assumes a simple C project with a main.c file and an output executable named 'my_program'.

CC = gcc
CFLAGS = -Wall -g
TARGET = my_program
SOURCES = main.c

# The 'all' target is the default target that will be executed if 'make' is run without arguments.
all: $(TARGET)

# Rule to build the target executable from its source files.
$(TARGET): $(SOURCES)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCES)

# The 'clean' target removes the compiled executable and any object files.
clean:
	rm -f $(TARGET) *.o

# The 'help' target prints out the available targets.
help:
	@echo "Available targets:"
	@echo "  all     - Builds the $(TARGET) executable (default)."
	@echo "  clean   - Removes the $(TARGET) executable and object files."
	@echo "  help    - Shows this help message."

.PHONY: all clean help