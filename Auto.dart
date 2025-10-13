class Auto {
  String brand;
  int year;

  Auto(this.brand, this.year);

  @override
  String toString() {
    return 'Auto(brand: $brand, year: $year)';
  }
}

void main() {
  var myCar = Auto('Tesla', 2022);
  print(myCar);
}