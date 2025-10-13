namespace py order_service
namespace java com.example.order

// Определение элемента заказа
struct OrderItem {
    1: required i64 productId,
    2: required i32 quantity,
    3: required double price
}

// Определение заказа
struct Order {
    1: required i64 orderId,
    2: required list<OrderItem> items,
    3: required string status,
    4: required string customerEmail
}

// Определение исключения
exception OrderNotFoundException {
    1: string message
}

// Определение сервиса
service OrderService {
    // Получить заказ по ID
    Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),

    // Создать новый заказ
    Order createOrder(1: Order order),

    // Обновить статус заказа
    void updateOrderStatus(1: i64 orderId, 2: string newStatus) throws (1: OrderNotFoundException e)
}