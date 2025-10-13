const { getRandomFileName } = require('./generate_random_filename');

function addNumbers(a, b) {
  return a + b;
}

const randomFileName = getRandomFileName();
console.log(`Generated file name: ${randomFileName}`);

// Save the function to the randomly named file
const fs = require('fs');
const functionCode = `// Generated function\nfunction addNumbers(a, b) {\n  return a + b;\n}\n\nmodule.exports = { addNumbers };\n`;
fs.writeFileSync(randomFileName, functionCode);
console.log(`Function saved to ${randomFileName}`);