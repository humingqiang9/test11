case class Point(x: Double, y: Double)

object Point extends App {
  val p = Point(1.0, 2.5)
  println(s"Created point: $p")
  // In a real scenario, you might save this to a file here.
  // For this task, defining the class and creating an instance suffices.
}
