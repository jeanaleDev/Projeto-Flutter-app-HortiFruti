import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projeto_app_hortifruit/domain/entities/fruit.dart';
import 'package:projeto_app_hortifruit/presentation/controller/fruit_provider.dart';

//provider (catágolo completo)
final fruitProvider = StateNotifierProvider<FruitNotifier, List<Fruit>>(
  (ref) => FruitNotifier(),
);

//provider de estado de categoria
final selectedFruitProvider = StateProvider((ref) => 'All');
//provider que filtra (ponte entre os dois acima)
final filteredFruitProvider = Provider<List<Fruit>>((ref) {
  //observa  a lista do coffeeNotifier
  final allFruits = ref.watch(fruitProvider);
  //observa qual categoria está selecionada
  final selectedType = ref.watch(selectedFruitProvider);
  if (selectedType == 'All') {
    return allFruits;
  }
  return allFruits.where((cf) => cf.name == selectedType).toList();
});
