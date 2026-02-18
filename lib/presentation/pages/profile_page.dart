import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projeto_app_hortifruit/core/routes/app_routes.dart';
import 'package:projeto_app_hortifruit/presentation/controller/auth_controller_provider.dart';
import 'package:projeto_app_hortifruit/presentation/controller/user_provider.dart';
import 'package:projeto_app_hortifruit/presentation/helpers/app_color.dart';
import 'package:projeto_app_hortifruit/presentation/widgets/my_buttom.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider);
    if (user == null) {
      return Scaffold(
        backgroundColor: Colors.green[100],
        body: Center(
          child: MyButtom(
            onTap: () {
              Navigator.pushReplacementNamed(context, AppRoutes.intro);
            },
            text: 'Login',
          ),
        ),
      );
    }
    return Scaffold(
      backgroundColor: Colors.green[100],
      appBar: AppBar(
        backgroundColor: Colors.green[100],
        elevation: 0,
        centerTitle: true,
        title: const Text("Minha Conta"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 30),

            // Avatar
            CircleAvatar(
              backgroundColor: AppColors.textDark,
              radius: 50,
              backgroundImage: AssetImage(user.avatarPath),
            ),

            const SizedBox(height: 16),

            Text(
              user.name,
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              user.email,
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700]),
            ),

            const SizedBox(height: 30),

            // Estatísticas
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ProfileStat(title: "Pedidos", value: user.orders.toString()),
                _ProfileStat(
                  title: "Favoritos",
                  value: user.favorites.toString(),
                ),
                _ProfileStat(title: "Pontos", value: user.points.toString()),
              ],
            ),

            const SizedBox(height: 30),

            // Menu
            _ProfileTile(icon: Icons.shopping_bag, title: "Meus Pedidos"),
            _ProfileTile(icon: Icons.location_on, title: "Endereços"),
            _ProfileTile(icon: Icons.settings, title: "Configurações"),
            _ProfileTile(icon: Icons.help, title: "Ajuda"),

            const Spacer(),

            // Logout
            MyButtom(
              onTap: () {
                ref.read(authcontrollerProvider.notifier).logout();
                Navigator.pushReplacementNamed(context, AppRoutes.intro);
              },
              text: 'Sair',
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String title;
  final String value;

  const _ProfileStat({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(title),
      ],
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;

  const _ProfileTile({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.green[700]),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }
}
