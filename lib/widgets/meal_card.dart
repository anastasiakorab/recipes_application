import 'package:flutter/material.dart';
import '../models/meal.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback onTap;

  const MealCard({
    super.key,
    required this.meal,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.all(12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [

            /// ⭐ ОВОЈ ДЕЛ ЈА ЦЕНТРИРА СЛИКАТА ПО ВИСИНА ⭐
            Expanded(
              flex: 2,
              child: Center(
                child: AspectRatio(
                  aspectRatio: 1.2, // форма на сликата
                  child: Image.network(
                    meal.thumbnail,
                    fit: BoxFit.contain,  // НЕ СЕ СЕЧЕ!
                  ),
                ),
              ),
            ),

            /// ⭐ ТЕКСТ: помал простор долу
            Expanded(
              flex: 1,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Text(
                    meal.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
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
