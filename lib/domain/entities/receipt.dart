import 'package:projeto_app_hortifruit/domain/entities/cart_item.dart';

class Receipt {
  final String orderId;
  final DateTime date;
  final List<CartItem> items;
  final double subtotal;
  final double deliveryFee;
  final double total;
  final String paymentMethod;

  Receipt({
    required this.orderId,
    required this.date,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.paymentMethod,
  });

  Receipt copyWith({
    String? orderId,
    DateTime? date,
    List<CartItem>? items,
    double? subtotal,
    double? deliveryFee,
    double? total,
    String? paymentMethod,
  }) {
    return Receipt(
      orderId: orderId ?? this.orderId,
      date: date ?? this.date,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      total: total ?? this.total,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }
}
