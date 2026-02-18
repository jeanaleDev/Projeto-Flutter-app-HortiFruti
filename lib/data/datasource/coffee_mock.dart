import 'package:projeto_app_hortifruit/domain/entities/fruit.dart';

class CoffeeMock {
  static List<Fruit> options = [
    Fruit(
      id: "1",
      name: "Morango",
      price: 4.99,
      descricao:
          "Morango Orgânico 250g: Morangos frescos, sem agrotóxicos, ricos em vitamina C, fibras e antioxidantes",
      imagePath: "assets/morangos.jpg",
    ),
    Fruit(
      id: "2",
      name: "Banana",
      price: 7.99,
      descricao:
          "A Banana Prata Orgânica é uma fruta nutritiva, cultivada sem o uso de agrotóxicos, ideal para quem busca saúde e sabor natural. ",
      imagePath: "assets/banana.jpg",
    ),
    Fruit(
      id: "3",
      name: "Maçã",
      price: 4.99,
      descricao:
          "A Maçã Gala Orgânica é uma fruta deliciosa e nutritiva, perfeita para incluir no dia a dia. Rica em fibras, vitaminas A, B e C",
      imagePath: "assets/apple.jpg",
    ),
    Fruit(
      id: "4",
      name: "Manga",
      price: 6.99,
      descricao:
          "Manga Palmer Orgânica Unidade é uma fruta fresca, cultivada sem o uso de agrotóxicos sintéticos, ideal para quem busca uma alimentação mais equilibrada e natural",
      imagePath: "assets/manga.jpg",
    ),
  ];
}
