import queue
import pickle
import os

class Crystal:
    """
    A class to manage a queue and save/load its state to/from a file.
    """

    def __init__(self, filename="crystal_queue.pkl"):
        """
        Initializes the Crystal object with an empty queue and a filename.

        Args:
            filename (str): The name of the file to save/load the queue. Defaults to 'crystal_queue.pkl'.
        """
        self.queue = queue.Queue()
        self.filename = filename

    def add(self, item):
        """
        Adds an item to the back of the queue.

        Args:
            item: The item to add.
        """
        self.queue.put(item)
        print(f"Added {item} to the queue.")

    def remove(self):
        """
        Removes and returns the item from the front of the queue.

        Returns:
            The item removed from the queue, or None if the queue is empty.
        """
        if not self.queue.empty():
            item = self.queue.get()
            print(f"Removed {item} from the queue.")
            return item
        else:
            print("Queue is empty. Cannot remove item.")
            return None

    def size(self):
        """
        Returns the number of items currently in the queue.

        Returns:
            int: The size of the queue.
        """
        return self.queue.qsize()

    def save(self):
        """
        Saves the current state of the queue to the specified file using pickle.
        """
        with open(self.filename, 'wb') as f:
            pickle.dump(list(self.queue.queue), f)
        print(f"Queue saved to {self.filename}.")

    def load(self):
        """
        Loads the state of the queue from the specified file using pickle.
        """
        if os.path.exists(self.filename):
            with open(self.filename, 'rb') as f:
                items = pickle.load(f)
            self.queue = queue.Queue()
            for item in items:
                self.queue.put(item)
            print(f"Queue loaded from {self.filename}.")
        else:
            print(f"File {self.filename} does not exist. Queue remains empty.")


# Example usage:
if __name__ == "__main__":
    # Create a Crystal instance with a specific filename
    my_crystal = Crystal("my_random_queue.pkl")

    # Add some items
    my_crystal.add("First Item")
    my_crystal.add("Second Item")
    my_crystal.add("Third Item")

    print(f"Current queue size: {my_crystal.size()}")

    # Save the queue
    my_crystal.save()

    # Remove an item
    my_crystal.remove()

    # Load the queue from the file (this will overwrite the current state)
    my_crystal.load()

    print(f"Current queue size after loading: {my_crystal.size()}")