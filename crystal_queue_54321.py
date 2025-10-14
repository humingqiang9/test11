import queue
import json
import os

class Crystal:
    """
    A class to manage a queue with save and load functionality.
    """

    def __init__(self):
        self._queue = queue.Queue()

    def add(self, item):
        """Add an item to the back of the queue."""
        self._queue.put(item)

    def remove(self):
        """Remove and return an item from the front of the queue."""
        if not self._queue.empty():
            return self._queue.get()
        else:
            raise IndexError("Queue is empty")

    def is_empty(self):
        """Check if the queue is empty."""
        return self._queue.empty()

    def size(self):
        """Return the size of the queue."""
        return self._queue.qsize()

    def save(self, filepath):
        """Save the current state of the queue to a JSON file."""
        items = []
        temp_queue = queue.Queue()
        while not self._queue.empty():
            item = self._queue.get()
            items.append(item)
            temp_queue.put(item)

        # Restore the original queue
        while not temp_queue.empty():
            self._queue.put(temp_queue.get())

        with open(filepath, 'w', encoding='utf-8') as f:
            json.dump(items, f)

    def load(self, filepath):
        """Load the queue state from a JSON file."""
        if not os.path.exists(filepath):
            raise FileNotFoundError(f"File {filepath} not found.")
        with open(filepath, 'r', encoding='utf-8') as f:
            items = json.load(f)

        self._queue = queue.Queue()
        for item in items:
            self._queue.put(item)
