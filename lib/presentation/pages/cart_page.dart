import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projeto_app_hortifruit/core/routes/app_routes.dart';
import 'package:projeto_app_hortifruit/presentation/controller/cart_provider.dart';
import 'package:projeto_app_hortifruit/presentation/helpers/app_color.dart';
import 'package:projeto_app_hortifruit/presentation/widgets/my_buttom.dart';

class CartPage extends ConsumerWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final total = ref.watch(cartProvider.notifier).total;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Carrinho"),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(cartProvider.notifier).clear();
            },
            icon: Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: cart.isEmpty
          ? Center(
              child: Text(
                "Nenhum item adicionado!",
                style: GoogleFonts.poppins(fontSize: 18),
              ),
            )
          : Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 140),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      final item = cart[index];

                      return Dismissible(
                        key: ValueKey(item.product.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                            color: Colors.red.shade400,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(Icons.delete, color: AppColors.textlight),
                        ),
                        onDismissed: (direction) {
                          ref.read(cartProvider.notifier).remove(item.product);
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.secondary,
                                AppColors.primary,
                                AppColors.textDark,
                              ],
                            ),
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.asset(
                                  item.product.imagePath,
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.product.name,
                                      style: GoogleFonts.poppins(
                                        fontSize: 18,
                                        color: AppColors.textlight,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      "\$ ${item.totalPrice.toStringAsFixed(2)}",
                                      style: GoogleFonts.poppins(
                                        color: AppColors.textlight,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              /// CONTROLE DE QUANTIDADE
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.card,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        ref
                                            .read(cartProvider.notifier)
                                            .decrement(item.product);
                                      },
                                      child: const Icon(Icons.remove, size: 18),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(item.quantity.toString()),
                                    const SizedBox(width: 10),
                                    GestureDetector(
                                      onTap: () {
                                        ref
                                            .read(cartProvider.notifier)
                                            .increment(item.product);
                                      },
                                      child: const Icon(Icons.add, size: 18),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                /// BOTTOM TOTAL
                Positioned(
                  bottom: 0,
                  right: 6,
                  left: 6,
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.primary, AppColors.textDark],
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Total:",
                          style: GoogleFonts.poppins(fontSize: 18),
                        ),
                        Text(
                          "\$ ${total.toStringAsFixed(2)}",
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textlight,
                          ),
                        ),
                        MyButtom(
                          onTap: () {
                            Navigator.pushNamed(context, AppRoutes.checkout);
                          },
                          text: "Ir para Checkout",
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
