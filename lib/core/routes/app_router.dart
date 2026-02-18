import 'package:flutter/material.dart';
import 'package:projeto_app_hortifruit/core/routes/app_routes.dart';
import 'package:projeto_app_hortifruit/domain/entities/receipt.dart';
import 'package:projeto_app_hortifruit/presentation/pages/checkout_page.dart';
import 'package:projeto_app_hortifruit/presentation/pages/home_page.dart';
import 'package:projeto_app_hortifruit/presentation/pages/intro_page.dart';
import 'package:projeto_app_hortifruit/presentation/pages/login_page.dart';
import 'package:projeto_app_hortifruit/presentation/pages/main_page.dart';
import 'package:projeto_app_hortifruit/presentation/pages/order_success_page.dart';

class AppRouter {
  static Route<dynamic> genereteRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.intro:
        return MaterialPageRoute(builder: (_) => const IntroPage());
      case AppRoutes.main:
        return MaterialPageRoute(builder: (_) => const MainPage());
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomePage());

      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => LoginPage());

      case AppRoutes.checkout:
        return MaterialPageRoute(builder: (_) => const CheckoutPage());

      case AppRoutes.orderSuccess:
        final receipt = settings.arguments as Receipt;
        return MaterialPageRoute(
          builder: (_) => OrderSuccessPage(receipt: receipt),
        );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("Rota não encontrada"))),
        );
    }
  }
}
