import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projeto_app_hortifruit/presentation/controller/selected_fruit_provider.dart';
import 'package:projeto_app_hortifruit/presentation/pages/cart_page.dart';
import 'package:projeto_app_hortifruit/presentation/widgets/my_fruit_tile.dart';
import 'package:projeto_app_hortifruit/presentation/widgets/my_fruit_type.dart';
import 'package:projeto_app_hortifruit/presentation/widgets/my_textfild.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final searchCtrl = TextEditingController();
  final List<String> coffeeCategories = [
    'All',
    'Banana',
    'Maçã',
    'Morango',
    'Manga',
  ];
  @override
  Widget build(BuildContext context) {
    final selectedType = ref.watch(selectedFruitProvider);
    final filteredFruits = ref.watch(filteredFruitProvider);
    return Scaffold(
      backgroundColor: Colors.green[100],
      appBar: AppBar(
        backgroundColor: Colors.green[100],
        leading: Icon(Icons.menu),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 24),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CartPage()),
                );
              },
              icon: Icon(Icons.shopping_cart),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              "Experimente as verdadeiras frutas orgânicas!",
              style: GoogleFonts.poppins(fontSize: 32),
            ),
          ),
          SizedBox(height: 24),
          MyTextfild(
            controller: searchCtrl,
            text: 'Encontre aqui...',
            icon: Icons.search,
          ),
          SizedBox(height: 24),
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: coffeeCategories.length,
              itemBuilder: (context, index) {
                final category = coffeeCategories[index];
                return MyFruitType(
                  coffeeType: category,
                  isSeleceted: category == selectedType,
                  onTap: () {
                    ref.read(selectedFruitProvider.notifier).state = category;
                  },
                );
              },
            ),
          ),
          Expanded(
            child: filteredFruits.isEmpty
                ? Center(child: Text("Nenhuma fruta encontrada"))
                : GridView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 14),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.75,
                    ),

                    // scrollDirection: Axis.horizontal,
                    itemCount: filteredFruits.length,
                    itemBuilder: (context, index) {
                      final fruit = filteredFruits[index];
                      return MyFruitTile(fruits: fruit);
                    },
                  ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: Text(
              "Especial para você",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
