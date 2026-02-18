import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projeto_app_hortifruit/data/datasource/coffee_mock.dart';
import 'package:projeto_app_hortifruit/domain/entities/fruit.dart';

class FruitNotifier extends StateNotifier<List<Fruit>> {
  FruitNotifier() : super(CoffeeMock.options);
}

final fruitProvider = StateNotifierProvider<FruitNotifier, List<Fruit>>(
  (ref) => FruitNotifier(),
);
