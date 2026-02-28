class Order {
  final int orderId;
  final String status;
  final String? paymentUrl;

  Order({
    required this.orderId,
    required this.status,
    this.paymentUrl,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    try {
      return Order(
        orderId: int.parse(json['order_id'].toString()),
        status: json['status']?.toString() ?? 'unknown',
        paymentUrl: json['payment_url']?.toString(),
      );
    } catch (e) {
      throw FormatException('Ошибка парсинга полей JSON: $e');
    }
  }
}