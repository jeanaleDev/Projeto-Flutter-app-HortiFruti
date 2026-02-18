import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyFruitType extends StatelessWidget {
  final String coffeeType;
  final bool isSeleceted;
  final VoidCallback onTap;
  const MyFruitType({
    super.key,
    required this.coffeeType,
    required this.isSeleceted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(left: 24),
        child: Column(
          children: [
            Text(
              coffeeType,
              style: GoogleFonts.poppins(
                fontSize: 18,
                color: isSeleceted ? Colors.green : Colors.white,
              ),
            ),
            if (isSeleceted)
              Container(
                height: 4,
                width: 4,
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
