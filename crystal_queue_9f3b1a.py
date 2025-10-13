class Crystal:
    """
    A simple queue management class named Crystal.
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

    def peek(self):
        """
        Returns the item from the front of the queue without removing it.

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
    # Create a Crystal queue instance
    my_crystal_queue = Crystal()

    # Add items to the queue
    my_crystal_queue.enqueue("First")
    my_crystal_queue.enqueue("Second")
    my_crystal_queue.enqueue("Third")

    print(f"Queue size: {my_crystal_queue.size()}")  # Output: 3
    print(f"Front item: {my_crystal_queue.peek()}")  # Output: "First"

    # Remove an item
    item = my_crystal_queue.dequeue()
    print(f"Dequeued: {item}")  # Output: "First"

    print(f"Queue size after dequeue: {my_crystal_queue.size()}")  # Output: 2