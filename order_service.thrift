namespace py order_service
namespace java order_service

// Определение типа данных для элемента заказа
struct OrderItem {
    1: required i64 productId,
    2: required string name,
    3: required i64 quantity,
    4: required double price
}

// Определение типа данных для заказа
struct Order {
    1: required i64 orderId,
    2: required list<OrderItem> items,
    3: required string customerEmail,
    4: optional string shippingAddress,
    5: required double totalAmount,
    6: optional string status = "PENDING" // Статус по умолчанию
}

// Исключение для ошибок, связанных с заказом
exception OrderNotFound {
    1: string message
}

exception InvalidOrder {
    1: string message
}

// Сервис для обработки заказов
service OrderProcessor {
    // Метод для создания нового заказа
    Order createOrder(1: Order order) throws (1: InvalidOrder io),

    // Метод для получения информации о заказе по его ID
    Order getOrder(1: i64 orderId) throws (1: OrderNotFound onf),

    // Метод для обновления статуса заказа
    void updateOrderStatus(1: i64 orderId, 2: string newStatus) throws (1: OrderNotFound onf),

    // Метод для расчета общей суммы заказа
    double calculateTotal(1: Order order)
}