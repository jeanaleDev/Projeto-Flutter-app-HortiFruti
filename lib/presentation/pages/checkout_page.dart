import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projeto_app_hortifruit/core/routes/app_routes.dart';
import 'package:projeto_app_hortifruit/domain/entities/receipt.dart';
import 'package:projeto_app_hortifruit/presentation/controller/auth_controller_provider.dart';
import 'package:projeto_app_hortifruit/presentation/controller/cart_provider.dart';
import 'package:projeto_app_hortifruit/presentation/helpers/app_color.dart';
import 'package:projeto_app_hortifruit/presentation/widgets/my_buttom.dart';

class CheckoutPage extends ConsumerWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);

    final subtotal = cart.fold(0.0, (sum, item) => sum + item.totalPrice);

    const deliveryFee = 5.0;
    final total = subtotal + deliveryFee;

    return Scaffold(
      appBar: AppBar(title: const Text("Checkout"), centerTitle: true),
      body: cart.isEmpty
          ? const Center(child: Text("Carrinho vazio"))
          : Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 160),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// RESUMO PEDIDO
                      Text(
                        "Resumo do Pedido",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),

                      ...cart.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "${item.quantity}x ${item.product.name}",
                                style: GoogleFonts.poppins(),
                              ),
                              Text(
                                "\$ ${item.totalPrice.toStringAsFixed(2)}",
                                style: GoogleFonts.poppins(),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const Divider(height: 40),

                      _priceRow("Subtotal", subtotal),
                      const SizedBox(height: 8),
                      _priceRow("Entrega", deliveryFee),
                      const SizedBox(height: 16),

                      _priceRow("Total", total, isBold: true),

                      const SizedBox(height: 40),

                      Text(
                        "Forma de Pagamento",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),

                      _paymentOption(
                        onTap: () {},
                        icon: Icons.credit_card,
                        title: "Cartão de Crédito",
                      ),
                      const SizedBox(height: 12),
                      _paymentOption(
                        icon: Icons.pix,
                        title: "Pix",
                        onTap: () {},
                      ),
                      const SizedBox(height: 12),
                      _paymentOption(
                        icon: Icons.money,
                        title: "Dinheiro",
                        onTap: () {},
                      ),
                    ],
                  ),
                ),

                /// BOTÃO FIXO
                Positioned(
                  bottom: 0,
                  left: 6,
                  right: 6,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.textDark, AppColors.secondary],
                      ),
                      color: AppColors.primary,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    child: MyButtom(
                      onTap: () {
                        //logica
                        final authState = ref.read(authcontrollerProvider);

                        if (authState.status != AuthStatus.authenticated) {
                          Navigator.pushNamed(context, AppRoutes.login);
                          return;
                        }
                        final cartItems = List.of(cart);
                        final receipt = Receipt(
                          orderId: "#${DateTime.now().millisecondsSinceEpoch}",
                          date: DateTime.now(),
                          items: cartItems,
                          subtotal: subtotal,
                          deliveryFee: deliveryFee,
                          total: total,
                          paymentMethod: "Pix",
                        );

                        ref.read(cartProvider.notifier).clear();
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.orderSuccess,
                          arguments: receipt,
                        );
                      },
                      text: "Finalizar Pedido ",
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _priceRow(String label, double value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontWeight: isBold ? FontWeight.w600 : null,
          ),
        ),
        Text(
          "\$ ${value.toStringAsFixed(2)}",
          style: GoogleFonts.poppins(
            fontWeight: isBold ? FontWeight.w600 : null,
            fontSize: isBold ? 18 : 14,
            color: isBold ? AppColors.primary : null,
          ),
        ),
      ],
    );
  }

  Widget _paymentOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.secondary, AppColors.primary],
          ),
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.card),
            const SizedBox(width: 16),
            Text(title, style: GoogleFonts.poppins()),
          ],
        ),
      ),
    );
  }
}
