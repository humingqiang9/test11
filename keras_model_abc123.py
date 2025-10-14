import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Define a Sequential model with one Dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,))  # Example: 10 neurons, ReLU activation, input shape 784
])

# Display the model's architecture
model.summary()

# Example: Save the model's architecture plot to a file (optional)
# keras.utils.plot_model(model, to_file='model.png', show_shapes=True)

# Example: Save the model itself in SavedModel format (optional)
# model.save('my_model')