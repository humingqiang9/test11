import tensorflow as tf
import numpy as np

# Generate random data for demonstration
X = np.random.rand(100, 1).astype(np.float32)
y = 3.5 * X + 2.0 + np.random.randn(100, 1).astype(np.float32)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
model.fit(X, y, epochs=50, verbose=0)

# Print the final weights
final_weights = model.get_weights()
print("Training finished.")
print(f"Learned weight (slope): {final_weights[0][0][0]:.4f}")
print(f"Learned bias (intercept): {final_weights[1][0]:.4f}")
