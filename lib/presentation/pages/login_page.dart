import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projeto_app_hortifruit/core/routes/app_routes.dart';
import 'package:projeto_app_hortifruit/presentation/controller/auth_controller_provider.dart';
import 'package:projeto_app_hortifruit/presentation/helpers/app_color.dart';

class LoginPage extends ConsumerWidget {
  final passwordCtrl = TextEditingController();
  final emaildCtrl = TextEditingController();
  LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authcontrollerProvider);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Login", style: GoogleFonts.poppins()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              "Entre com sua conta",
              style: GoogleFonts.poppins(fontSize: 20),
            ),
            SizedBox(height: 20),
            TextField(
              controller: emaildCtrl,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.email_outlined),
                hintText: "E-mail",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.primary),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.primary),
                ),
              ),
            ),
            SizedBox(height: 12),
            TextField(
              controller: passwordCtrl,

              obscureText: true,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.lock_outline),
                hintText: "Senha",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.primary),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.primary),
                ),
              ),
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Não tem conta?", style: GoogleFonts.poppins()),
                SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    //navega para cadastros
                  },
                  child: Text(
                    "clique aqui!",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            if (authState.status == AuthStatus.error)
              Text(
                authState.errorMessage ?? "",
                style: GoogleFonts.poppins(color: Colors.redAccent),
              ),
            SizedBox(height: 20),
            SizedBox(
              width: 200,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                ),
                onPressed: authState.status == AuthStatus.loading
                    ? null
                    : () async {
                        final success = await ref
                            .read(authcontrollerProvider.notifier)
                            .login(emaildCtrl.text, passwordCtrl.text);
                        if (success) {
                          Navigator.pushNamedAndRemoveUntil(
                            // ignore: use_build_context_synchronously
                            context,
                            AppRoutes.checkout,
                            (route) => false,
                          );
                        }
                      },
                child: authState.status == AuthStatus.loading
                    ? CircularProgressIndicator()
                    : Text(
                        "Entrar",
                        style: GoogleFonts.poppins(
                          color: AppColors.textlight,
                          fontSize: 18,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
