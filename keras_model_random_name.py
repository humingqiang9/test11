# This file defines a simple Keras model with one dense layer.
# To run this script, you need to install TensorFlow first.
# You can install it using: pip install tensorflow

import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Define a Sequential model with one Dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(100,))  # Example: 100 input features, 10 output units
])

# Display the model summary
model.summary()