const { v4: uuidv4 } = require('uuid');

function getRandomFileName(extension = 'js') {
  return `${uuidv4()}.${extension}`;
}

module.exports = { getRandomFileName };