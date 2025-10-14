import uuid
from collections import deque

class Crystal:
    """
    A class to manage a queue, with a random name assigned at initialization.
    Internally uses a collections.deque for efficient queue operations.
    """

    def __init__(self):
        """
        Initializes the Crystal instance with a random UUID-based name and an empty queue.
        """
        self.name = f"Crystal_{uuid.uuid4().hex[:8]}"
        self._queue = deque()

    def enqueue(self, item):
        """
        Adds an item to the back of the queue.

        Args:
            item: The item to be added to the queue.
        """
        self._queue.append(item)
        print(f"Enqueued: {item}. Current queue length: {len(self._queue)}")

    def dequeue(self):
        """
        Removes and returns the item from the front of the queue.

        Returns:
            The item that was at the front of the queue.

        Raises:
            IndexError: If the queue is empty when trying to dequeue.
        """
        if not self._queue:
            raise IndexError("Cannot dequeue from an empty queue.")
        item = self._queue.popleft()
        print(f"Dequeued: {item}. Current queue length: {len(self._queue)}")
        return item

    def peek(self):
        """
        Returns the item at the front of the queue without removing it.

        Returns:
            The item at the front of the queue.

        Raises:
            IndexError: If the queue is empty when trying to peek.
        """
        if not self._queue:
            raise IndexError("Cannot peek into an empty queue.")
        return self._queue[0]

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
        """
        return len(self._queue)

    def get_name(self):
        """
        Returns the random name assigned to this Crystal instance.
        """
        return self.name
