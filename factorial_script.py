import math
import random
import string
import inspect


def factorial(n):
    """
    Calculates the factorial of a non-negative integer n.

    Args:
        n (int): The non-negative integer to calculate the factorial for.

    Returns:
        int: The factorial of n.

    Raises:
        ValueError: If n is negative.
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers.")
    # Using math.prod for efficiency and clarity
    return math.prod(range(1, n + 1))


def generate_random_filename(length=10, prefix="factorial_", suffix=".py"):
    """
    Generates a random filename.

    Args:
        length (int): The length of the random part of the filename. Default is 10.
        prefix (str): The prefix for the filename. Default is "factorial_".
        suffix (str): The suffix for the filename. Default is ".py".

    Returns:
        str: A randomly generated filename.
    """
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=length))
    return f"{prefix}{random_part}{suffix}"


if __name__ == "__main__":
    # Example usage
    try:
        num = 5
        result = factorial(num)
        print(f"The factorial of {num} is {result}")

        # Generate a random filename
        filename = generate_random_filename()

        # Write the function definition to the file
        with open(filename, 'w') as f:
            f.write('# This file was automatically generated\n\n')
            f.write(inspect.getsource(factorial))

        print(f"Function 'factorial' saved to {filename}")

    except ValueError as e:
        print(f"Error: {e}")
