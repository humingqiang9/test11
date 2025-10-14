# This file was automatically generated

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
