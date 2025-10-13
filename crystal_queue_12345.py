import queue
import threading
import time

class Crystal:
    """
    A class to manage a queue with thread-safe operations.
    """

    def __init__(self):
        self._queue = queue.Queue()
        self._lock = threading.Lock()

    def enqueue(self, item):
        """
        Adds an item to the back of the queue.
        """
        with self._lock:
            self._queue.put(item)
            print(f"Enqueued: {item}")

    def dequeue(self):
        """
        Removes and returns the item from the front of the queue.
        Returns None if the queue is empty.
        """
        with self._lock:
            if not self._queue.empty():
                item = self._queue.get()
                print(f"Dequeued: {item}")
                return item
            else:
                print("Queue is empty, cannot dequeue.")
                return None

    def peek(self):
        """
        Returns the item at the front of the queue without removing it.
        Returns None if the queue is empty.
        """
        with self._lock:
            if not self._queue.empty():
                # Get the item and put it back, not ideal for performance but demonstrates peeking
                item = self._queue.get()
                temp_queue = queue.Queue()
                temp_queue.put(item)
                while not self._queue.empty():
                    temp_queue.put(self._queue.get())
                self._queue = temp_queue
                print(f"Peeked: {item}")
                return item
            else:
                print("Queue is empty, nothing to peek.")
                return None

    def size(self):
        """
        Returns the number of items in the queue.
        """
        with self._lock:
            size = self._queue.qsize()
            print(f"Queue size: {size}")
            return size

    def is_empty(self):
        """
        Checks if the queue is empty.
        """
        with self._lock:
            is_empty = self._queue.empty()
            print(f"Is queue empty? {is_empty}")
            return is_empty


# Example usage:
if __name__ == "__main__":
    crystal_queue = Crystal()

    crystal_queue.enqueue("Item 1")
    crystal_queue.enqueue("Item 2")
    crystal_queue.size()
    crystal_queue.peek()
    crystal_queue.dequeue()
    crystal_queue.size()
    crystal_queue.is_empty()
    crystal_queue.dequeue()
    crystal_queue.is_empty()