import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projeto_app_hortifruit/domain/entities/fruit.dart';
import 'package:projeto_app_hortifruit/presentation/controller/cart_provider.dart';
import 'package:projeto_app_hortifruit/presentation/controller/favorite_provider.dart';
import 'package:projeto_app_hortifruit/presentation/helpers/app_color.dart';
import 'package:projeto_app_hortifruit/presentation/pages/cart_page.dart';
import 'package:projeto_app_hortifruit/presentation/widgets/my_buttom.dart';

class DetailPage extends ConsumerWidget {
  final Fruit fruit;
  const DetailPage({super.key, required this.fruit});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset(fruit.imagePath, fit: BoxFit.cover),
          ),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildIconBtn(
                    Icons.arrow_back_ios_new,
                    () => Navigator.pop(context),
                  ),
                  _buildIconBtn(Icons.favorite, () {
                    ref.read(favoriteProvider.notifier).toggle(fruit);
                  }),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            child: Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.transparent.withValues(alpha: 0.5),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            fruit.name,
                            style: GoogleFonts.poppins(
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textlight,
                            ),
                          ),
                        ],
                      ),
                      _buildInfoBadge('Adicionar', Icons.add, () {
                        ref.read(cartProvider.notifier).add(fruit);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Item adicionado ao carrinho!"),
                            duration: Duration(milliseconds: 800),
                          ),
                        );
                      }),
                    ],
                  ),

                  SizedBox(height: 12),

                  Text(
                    fruit.descricao,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      height: 1.6,
                      color: AppColors.textlight,
                    ),
                  ),
                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Preço",
                            style: GoogleFonts.poppins(
                              color: AppColors.textlight,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "\$ ${fruit.price.toStringAsFixed(2)}",
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              color: AppColors.textlight,
                            ),
                          ),
                        ],
                      ),

                      MyButtom(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => CartPage()),
                          );
                        },
                        text: "Comprar",
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
    );
  }

  Widget _buildInfoBadge(String text, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.card.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary),
            Text(
              text,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
