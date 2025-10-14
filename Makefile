# This is a simple Makefile to compile and clean a C project.
# It assumes a single source file named 'main.c' and creates an executable named 'app'.

CC = gcc
CFLAGS = -Wall -g # Include warnings and debug info by default
SRCS = main.c
TARGET = app

# The 'all' target is the default goal.
all: $(TARGET)

# Rule to build the target executable.
$(TARGET): $(SRCS)
	$(CC) $(CFLAGS) -o $@ $^

# The 'clean' target removes the compiled executable.
clean:
	rm -f $(TARGET)

# The 'help' target prints available targets.
help:
	@echo "Available targets:"
	@echo "  all   - Build the application (default)"
	@echo "  clean - Remove the compiled executable"
	@echo "  help  - Show this help message"

.PHONY: all clean help