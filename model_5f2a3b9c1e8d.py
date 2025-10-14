import torch
import torch.nn as nn
import torch.optim as optim

# Define the neural network model
class BinaryClassifier(nn.Module):
    def __init__(self, input_size=10, hidden_size=64, output_size=1):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.relu = nn.ReLU()
        self.fc2 = nn.Linear(hidden_size, hidden_size)
        self.fc3 = nn.Linear(hidden_size, output_size)
        self.sigmoid = nn.Sigmoid()

    def forward(self, x):
        x = self.fc1(x)
        x = self.relu(x)
        x = self.fc2(x)
        x = self.relu(x)
        x = self.fc3(x)
        x = self.sigmoid(x)
        return x

# Example usage:
if __name__ == "__main__":
    # Initialize the model
    model = BinaryClassifier(input_size=10)

    # Create a dummy input batch (batch_size=32, features=10)
    dummy_input = torch.randn(32, 10)

    # Perform a forward pass
    output = model(dummy_input)
    print(f"Model output shape: {output.shape}")
    print(f"Sample output (first 5): {output[:5].flatten()}")

    # Define a loss function and optimizer
    criterion = nn.BCELoss()
    optimizer = optim.Adam(model.parameters(), lr=0.001)

    print("\nModel structure:")
    print(model)
    print(f"\nTotal parameters: {sum(p.numel() for p in model.parameters())}")
