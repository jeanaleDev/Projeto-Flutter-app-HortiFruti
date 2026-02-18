import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projeto_app_hortifruit/domain/entities/fruit.dart';
import 'package:projeto_app_hortifruit/presentation/helpers/app_color.dart';
import 'package:projeto_app_hortifruit/presentation/pages/detail_page.dart';

class MyFruitTile extends StatelessWidget {
  final Fruit fruits;
  const MyFruitTile({super.key, required this.fruits});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.secondary, AppColors.textDark],
        ),
        borderRadius: BorderRadius.circular(12),
        color: Colors.green[500],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),

            child: Image.asset(
              fruits.imagePath,
              width: double.infinity,
              height: 84,
              fit: BoxFit.cover,
            ),
          ),
          Text(
            fruits.name,
            style: GoogleFonts.poppins(
              fontSize: 18,
              color: AppColors.textlight,
            ),
          ),
          SizedBox(height: 4),
          Text(
            fruits.descricao,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: GoogleFonts.poppins(color: Colors.white),
          ),
          SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "\$ ${fruits.price.toStringAsFixed(2)}",
                style: GoogleFonts.poppins(color: AppColors.textlight),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailPage(fruit: fruits),
                    ),
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(Icons.add),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
