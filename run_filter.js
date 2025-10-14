const { filterEvenNumbers } = require('./filter_even.js');
const fs = require('fs');

const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
console.log('Original array:', testArray);

const evenNumbers = filterEvenNumbers(testArray);
console.log('Filtered even numbers:', evenNumbers);

// Generate a random filename in Node.js
const randomFileName = `output_${Math.floor(Math.random() * 10000)}.txt`;
fs.writeFileSync(randomFileName, evenNumbers.join(', '));
console.log(`Filtered numbers saved to ${randomFileName}`);
