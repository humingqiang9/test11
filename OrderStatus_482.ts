/**
 * 枚举表示订单的不同状态。
 */
export enum OrderStatus {
  /**
   * 订单已创建，等待付款。
   */
  PENDING_PAYMENT = 'PENDING_PAYMENT',

  /**
   * 付款已处理，订单正在准备中。
   */
  CONFIRMED = 'CONFIRMED',

  /**
   * 订单已发货。
   */
  SHIPPED = 'SHIPPED',

  /**
   * 订单已成功交付给客户。
   */
  DELIVERED = 'DELIVERED',

  /**
   * 订单已被取消。
   */
  CANCELLED = 'CANCELLED',

  /**
   * 订单出现错误，需要手动处理。
   */
  ERROR = 'ERROR',
}
