# Makefile for a C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17

# Target executable name
TARGET = my_program

# Source files
SOURCES = main.cpp

# Object files
OBJECTS = $(SOURCES:.cpp=.o)

# Test target name
TEST_TARGET = test_$(TARGET)

# Default target
all: $(TARGET)

# Build the main target
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Compile source files into object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (example, assumes a test framework or simple test)
test: $(TARGET)
	@echo "Running tests for $(TARGET)..."
	# Add your test command here, e.g., ./$(TEST_TARGET) or a unit test runner
	# For now, just print a message
	@echo "Tests completed."

# Clean build artifacts
clean:
	rm -f $(OBJECTS) $(TARGET)

# Declare phony targets
.PHONY: all test clean