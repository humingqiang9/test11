import numpy as np

def main():
    # Define two 3x3 matrices
    matrix_a = np.array([[1, 2, 3],
                         [4, 5, 6],
                         [7, 8, 9]])

    matrix_b = np.array([[9, 8, 7],
                         [6, 5, 4],
                         [3, 2, 1]])

    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternatively, you can use the @ operator: result = matrix_a @ matrix_b

    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    print("\nResult of A * B:")
    print(result)

if __name__ == "__main__":
    main()
