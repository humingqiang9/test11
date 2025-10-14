namespace py order_service
namespace java com.example.order

// Определение структуры заказа
struct Order {
  1: i64 id,
  2: string customer_name,
  3: string product,
  4: i32 quantity,
  5: double price,
}

// Определение исключения
exception OrderNotFoundException {
  1: string message
}

// Определение сервиса
service OrderService {
  // Метод для получения заказа по ID
  Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException notFound),

  // Метод для сохранения нового заказа
  void saveOrder(1: Order order),
}