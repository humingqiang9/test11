import numpy as np

def main():
    # Define two 3x3 matrices
    A = np.array([[1, 2, 3],
                  [4, 5, 6],
                  [7, 8, 9]])

    B = np.array([[9, 8, 7],
                  [6, 5, 4],
                  [3, 2, 1]])

    print("Matrix A:")
    print(A)
    print("\nMatrix B:")
    print(B)

    # Perform matrix multiplication using np.dot
    C = np.dot(A, B)

    print("\nResult of A * B:")
    print(C)

    # Alternative way to perform matrix multiplication using @ operator
    D = A @ B
    print("\nResult of A @ B (should be the same):")
    print(D)

if __name__ == "__main__":
    main()