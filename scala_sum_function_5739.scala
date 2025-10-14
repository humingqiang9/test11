object NumberSummer {
  // Функция для суммирования списка чисел
  def sumNumbers(numbers: List[Int]): Int = {
    numbers.sum
  }

  // Альтернативная реализация с использованием рекурсии
  def sumNumbersRecursive(numbers: List[Int]): Int = {
    numbers match {
      case Nil => 0
      case head :: tail => head + sumNumbersRecursive(tail)
    }
  }

  def main(args: Array[String]): Unit = {
    val exampleList = List(1, 2, 3, 4, 5)
    println(s"Сумма элементов списка $exampleList: ${sumNumbers(exampleList)}")
    println(s"Сумма элементов (рекурсивно): ${sumNumbersRecursive(exampleList)}")
  }
}