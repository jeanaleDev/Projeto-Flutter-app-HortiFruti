// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:projeto_app_hortifruit/domain/entities/fruit.dart';

class CartItem {
  final Fruit product;
  int quantity;
  CartItem({required this.product, this.quantity = 1});

  CartItem copyWith({int? quantity}) {
    return CartItem(product: product, quantity: quantity ?? this.quantity);
  }

  double get totalPrice => product.price * quantity;
}
