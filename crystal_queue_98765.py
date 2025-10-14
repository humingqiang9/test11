import random

class Crystal:
    """
    A simple queue management class.
    """

    def __init__(self):
        """Initializes an empty queue."""
        self._queue = []

    def enqueue(self, item):
        """Adds an item to the end of the queue."""
        self._queue.append(item)

    def dequeue(self):
        """Removes and returns the item from the front of the queue.
        Returns None if the queue is empty.
        """
        if self.is_empty():
            return None
        return self._queue.pop(0)

    def is_empty(self):
        """Checks if the queue is empty."""
        return len(self._queue) == 0

    def size(self):
        """Returns the number of items in the queue."""
        return len(self._queue)

    def peek(self):
        """Returns the item at the front of the queue without removing it.
        Returns None if the queue is empty.
        """
        if self.is_empty():
            return None
        return self._queue[0]

# Example usage:
# if __name__ == "__main__":
#     cq = Crystal()
#     cq.enqueue("first")
#     cq.enqueue("second")
#     print(f"Queue size: {cq.size()}")
#     print(f"Dequeue: {cq.dequeue()}")
#     print(f"Queue is empty: {cq.is_empty()}")