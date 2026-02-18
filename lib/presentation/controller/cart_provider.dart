import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projeto_app_hortifruit/domain/entities/cart_item.dart';
import 'package:projeto_app_hortifruit/domain/entities/fruit.dart';

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier();
});

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  void add(Fruit coffee) {
    final index = state.indexWhere((item) => item.product.id == coffee.id);
    if (index >= 0) {
      final updateItem = state[index].copyWith(
        quantity: state[index].quantity + 1,
      );
      state = [...state..[index] = updateItem];
    } else {
      state = [...state, CartItem(product: coffee)];
    }
  }

  void increment(Fruit coffee) {
    final index = state.indexWhere((item) => item.product.id == coffee.id);
    if (index >= 0) {
      final updateItem = state[index].copyWith(
        quantity: state[index].quantity + 1,
      );
      state = [...state..[index] = updateItem];
    }
  }

  void decrement(Fruit coffee) {
    final index = state.indexWhere((item) => item.product.id == coffee.id);
    if (index >= 0) {
      final item = state[index];
      if (item.quantity > 1) {
        final updateItem = item.copyWith(quantity: item.quantity - 1);
        state = [...state..[index] = updateItem];
      } else {
        remove(coffee);
      }
    }
  }

  void remove(Fruit coffee) {
    state = state.where((cf) => cf.product.id != coffee.id).toList();
  }

  void clear() {
    state = [];
  }

  double get total => state.fold(0, (sum, item) => sum + item.totalPrice);
}
