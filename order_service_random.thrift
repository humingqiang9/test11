namespace py orderservice
namespace java orderservice

// Определение типа данных для элемента заказа
struct OrderItem {
    1: required i64 productId,
    2: required string name,
    3: required i32 quantity,
    4: required double price
}

// Определение типа данных для заказа
struct Order {
    1: required i64 id,
    2: required list<OrderItem> items,
    3: required double totalAmount,
    4: required string status,
    5: optional string customerEmail
}

// Исключение для ошибок, связанных с заказом
exception OrderNotFoundException {
    1: string message
}

// Определение сервиса
service OrderService {
    // Создать новый заказ
    Order createOrder(1: list<OrderItem> items, 2: string customerEmail),

    // Получить заказ по ID
    Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException notFound),

    // Обновить статус заказа
    void updateOrderStatus(1: i64 orderId, 2: string newStatus) throws (1: OrderNotFoundException notFound),

    // Удалить заказ
    void deleteOrder(1: i64 orderId) throws (1: OrderNotFoundException notFound)
}