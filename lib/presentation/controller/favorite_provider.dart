import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projeto_app_hortifruit/domain/entities/fruit.dart';

final favoriteProvider = StateNotifierProvider((ref) {
  return FavoriteNotifier();
});

class FavoriteNotifier extends StateNotifier<List<Fruit>> {
  FavoriteNotifier() : super([]);

  void toggle(Fruit coffee) {
    if (state.contains(coffee)) {
      state = state.where((c) => c != coffee).toList();
    } else {
      state = [...state, coffee];
    }
  }
}
