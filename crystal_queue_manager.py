"""
A class to manage a queue, named Crystal.
This class provides basic queue operations like enqueue, dequeue, and checking if empty.
"""

class Crystal:
    """
    A simple queue management class.
    """

    def __init__(self):
        """Initializes an empty queue."""
        self._queue = []

    def enqueue(self, item):
        """Adds an item to the back of the queue."""
        self._queue.append(item)

    def dequeue(self):
        """Removes and returns the item from the front of the queue."""
        if self.is_empty():
            raise IndexError("dequeue from an empty queue")
        return self._queue.pop(0)

    def is_empty(self):
        """Checks if the queue is empty."""
        return len(self._queue) == 0

    def size(self):
        """Returns the number of items in the queue."""
        return len(self._queue)

    def peek(self):
        """Returns the item at the front of the queue without removing it."""
        if self.is_empty():
            raise IndexError("peek from an empty queue")
        return self._queue[0]

# Example usage:
# if __name__ == "__main__":
#     crystal_queue = Crystal()
#     crystal_queue.enqueue(1)
#     crystal_queue.enqueue(2)
#     print(crystal_queue.dequeue())  # Output: 1
#     print(crystal_queue.size())     # Output: 1