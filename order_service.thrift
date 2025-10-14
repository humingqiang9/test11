namespace py order_service
namespace java com.example.order

// Типы ошибок
enum OrderErrorCode {
    UNKNOWN_ERROR = 0,
    INVALID_ORDER = 1,
    PAYMENT_FAILED = 2,
    INSUFFICIENT_STOCK = 3,
}

exception OrderException {
    1: OrderErrorCode code,
    2: string message
}

// Тип данных для элемента заказа
struct OrderItem {
    1: i64 product_id,
    2: i32 quantity,
    3: double price
}

// Тип данных для заказа
struct Order {
    1: i64 id,
    2: list<OrderItem> items,
    3: double total_amount,
    4: string status,
    5: string customer_email
}

// Сервис обработки заказов
service OrderService {
    // Создать новый заказ
    Order create_order(1: list<OrderItem> items, 2: string customer_email) throws (1: OrderException ex),

    // Получить информацию о заказе по ID
    Order get_order(1: i64 order_id) throws (1: OrderException ex),

    // Обновить статус заказа
    void update_order_status(1: i64 order_id, 2: string new_status) throws (1: OrderException ex),

    // Рассчитать общую сумму заказа
    double calculate_total(1: list<OrderItem> items) throws (1: OrderException ex)
}