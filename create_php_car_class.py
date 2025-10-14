#!/usr/bin/env python3
import tempfile

php_code = '''<?php

class Car {
    private $brand;
    private $model;

    public function __construct($brand, $model) {
        $this->brand = $brand;
        $this->model = $model;
    }

    public function start() {
        echo "The {$this->brand} {$this->model} is starting... Vroom!\n";
    }
}

// Example usage:
// $myCar = new Car("Toyota", "Camry");
// $myCar->start();

?>
'''

# Create a temporary file with a .php extension
with tempfile.NamedTemporaryFile(mode='w', suffix='.php', delete=False) as f:
    f.write(php_code)
    print(f"PHP class saved to: {f.name}")
