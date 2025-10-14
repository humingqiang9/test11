import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple feedforward neural network for binary classification.
    It has an input layer, two hidden layers, and an output layer.
    ReLU activation is used for hidden layers, and Sigmoid for the output.
    """
    def __init__(self, input_size):
        super(BinaryClassifier, self).__init__()
        # First hidden layer
        self.fc1 = nn.Linear(input_size, 128)
        # Second hidden layer
        self.fc2 = nn.Linear(128, 64)
        # Output layer for binary classification (1 output unit)
        self.fc3 = nn.Linear(64, 1)
        # Dropout layer for regularization
        self.dropout = nn.Dropout(p=0.2)

    def forward(self, x):
        # Apply ReLU activation after first linear layer
        x = F.relu(self.fc1(x))
        # Apply dropout
        x = self.dropout(x)
        # Apply ReLU activation after second linear layer
        x = F.relu(self.fc2(x))
        # Apply dropout again
        x = self.dropout(x)
        # Final output layer, apply Sigmoid to get probability between 0 and 1
        x = torch.sigmoid(self.fc3(x))
        return x

# Example usage:
# model = BinaryClassifier(input_size=10)
# print(model)
# dummy_input = torch.randn(1, 10)
# output = model(dummy_input)
# print(output)