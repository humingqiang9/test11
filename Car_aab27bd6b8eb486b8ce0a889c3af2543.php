<?php

class Car {
    private $started = false;

    public function start() {
        if (!$this->started) {
            $this->started = true;
            echo "The car is now started.\n";
        } else {
            echo "The car is already running.\n";
        }
    }

    public function isStarted() {
        return $this->started;
    }
}

// Example usage:
// $myCar = new Car();
// $myCar->start(); // Output: The car is now started.
// $myCar->start(); // Output: The car is already running.

?>