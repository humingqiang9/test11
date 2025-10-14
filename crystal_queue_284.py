"""
A class to manage a queue using a list.
"""
import random
import string


class Crystal:
    """
    A simple queue manager class named Crystal.
    Internally uses a Python list to represent the queue.
    """

    def __init__(self):
        """
        Initializes an empty queue.
        """
        self._queue = []

    def enqueue(self, item):
        """
        Adds an item to the end of the queue.

        Args:
            item: The item to be added.
        """
        self._queue.append(item)

    def dequeue(self):
        """
        Removes and returns the item from the front of the queue.

        Returns:
            The item that was at the front of the queue, or None if the queue is empty.
        """
        if not self.is_empty():
            return self._queue.pop(0)
        else:
            return None

    def front(self):
        """
        Returns the item at the front of the queue without removing it.

        Returns:
            The item that is at the front of the queue, or None if the queue is empty.
        """
        if not self.is_empty():
            return self._queue[0]
        else:
            return None

    def is_empty(self):
        """
        Checks if the queue is empty.

        Returns:
            True if the queue is empty, False otherwise.
        """
        return len(self._queue) == 0

    def size(self):
        """
        Returns the number of items in the queue.

        Returns:
            The size of the queue.
        """
        return len(self._queue)


# Example usage:
if __name__ == "__main__":
    # Create an instance of Crystal
    my_crystal = Crystal()

    # Add some items
    my_crystal.enqueue("First")
    my_crystal.enqueue("Second")
    my_crystal.enqueue("Third")

    print(f"Queue size: {my_crystal.size()}")
    print(f"Front item: {my_crystal.front()}")
    print(f"Dequeue item: {my_crystal.dequeue()}")
    print(f"Queue size after dequeue: {my_crystal.size()}")