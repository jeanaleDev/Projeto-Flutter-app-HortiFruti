// ignore_for_file: public_member_api_docs, sort_constructors_first
class Fruit {
  final String id;
  final String name;
  final double price;
  final String descricao;
  final String imagePath;
  Fruit({
    required this.id,
    required this.name,
    required this.price,
    required this.descricao,
    required this.imagePath,
  });

  Fruit copyWith({
    String? id,
    String? name,
    double? price,
    String? descricao,
    String? imagePath,
  }) {
    return Fruit(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      descricao: descricao ?? this.descricao,
      imagePath: imagePath ?? this.imagePath,
    );
  }
}
