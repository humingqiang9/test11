namespace py orderservice
namespace java orderservice

// Типы данных
struct Order {
  1: i64 id,
  2: string customer_name,
  3: list<OrderItem> items,
  4: string status,
  5: double total_amount
}

struct OrderItem {
  1: i64 product_id,
  2: string product_name,
  3: i32 quantity,
  4: double price
}

// Исключения
exception OrderNotFoundException {
  1: string message
}

exception InvalidOrderException {
  1: string message
}

// Сервис
service OrderService {
  // Создать новый заказ
  Order createOrder(1: Order order) throws (1: InvalidOrderException e),

  // Получить заказ по ID
  Order getOrder(1: i64 id) throws (1: OrderNotFoundException e),

  // Обновить статус заказа
  void updateOrderStatus(1: i64 id, 2: string status) throws (1: OrderNotFoundException e),

  // Получить все заказы
  list<Order> getAllOrders()
}