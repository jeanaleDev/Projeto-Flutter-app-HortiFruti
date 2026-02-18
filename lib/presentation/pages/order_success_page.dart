import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projeto_app_hortifruit/core/routes/app_routes.dart';
import 'package:projeto_app_hortifruit/domain/entities/receipt.dart';
import 'package:projeto_app_hortifruit/presentation/helpers/app_color.dart';
import 'package:projeto_app_hortifruit/presentation/widgets/my_buttom.dart';

class OrderSuccessPage extends StatefulWidget {
  final Receipt receipt;

  const OrderSuccessPage({super.key, required this.receipt});

  @override
  State<OrderSuccessPage> createState() => _OrderSuccessPageState();
}

class _OrderSuccessPageState extends State<OrderSuccessPage> {
  bool animate = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (!mounted) return;
      setState(() => animate = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final recibo = widget.receipt;

    return Scaffold(
      backgroundColor: Colors.green[100],
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 40, 24, 140),
              child: Column(
                children: [
                  AnimatedScale(
                    scale: animate ? 1 : 0.6,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.elasticOut,
                    child: Container(
                      padding: const EdgeInsets.all(28),
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        size: 70,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  AnimatedOpacity(
                    opacity: animate ? 1 : 0,
                    duration: const Duration(milliseconds: 600),
                    child: Text(
                      "Pedido Confirmado!",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Obrigado pela sua compra 🎉",
                    style: GoogleFonts.poppins(fontSize: 14),
                  ),

                  const SizedBox(height: 40),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Pedido ${recibo.orderId}",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "${recibo.date.day}/${recibo.date.month}/${recibo.date.year} • "
                          "${recibo.date.hour}:${recibo.date.minute.toString().padLeft(2, '0')}",
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),

                        const Divider(height: 30),

                        ...recibo.items.map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    "${item.quantity}x ${item.product.name}",
                                    style: GoogleFonts.poppins(),
                                  ),
                                ),
                                Text(
                                  "\$ ${item.totalPrice.toStringAsFixed(2)}",
                                  style: GoogleFonts.poppins(),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const Divider(height: 30),

                        _receiptRow("Subtotal", recibo.subtotal),
                        _receiptRow("Entrega", recibo.deliveryFee),
                        const SizedBox(height: 8),
                        _receiptRow("Total", recibo.total, isBold: true),

                        const SizedBox(height: 20),

                        Text(
                          "Pagamento: ${recibo.paymentMethod}",
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              bottom: 0,
              left: 6,
              right: 6,
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.textDark, AppColors.secondary],
                  ),
                  color: AppColors.primary,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(30),
                  ),
                ),
                child: MyButtom(
                  onTap: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.main,
                      (route) => false,
                    );
                  },
                  text: "Voltar para o Início",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _receiptRow(String label, double value, {bool isBold = false}) {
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
            fontSize: isBold ? 16 : 14,
            color: isBold ? AppColors.primary : null,
          ),
        ),
      ],
    );
  }
}
