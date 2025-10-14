/**
 * Filters even numbers from an array of integers.
 * @param {number[]} arr - The input array of integers.
 * @returns {number[]} A new array containing only the even numbers.
 */
function filterEvenNumbers(arr) {
  if (!Array.isArray(arr)) {
    throw new Error("Input must be an array.");
  }
  return arr.filter(num => typeof num === 'number' && num % 2 === 0);
}

module.exports = { filterEvenNumbers };
