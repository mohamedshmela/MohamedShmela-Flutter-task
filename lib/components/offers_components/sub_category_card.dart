import 'package:flutter/material.dart';

class SubCategoryCard extends StatelessWidget {
  const SubCategoryCard({super.key, required this.title, required this.image});

  final String title;
  final String image;

  @override
  Widget build(BuildContext context) {
    const titleColor = Color.fromRGBO(9, 15, 31, 1);

    return Container(
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          Container(
            height: 90,
            width: 90,
            decoration: BoxDecoration(
              color: const Color.fromRGBO(0, 0, 0, 0.1),
              borderRadius: BorderRadius.circular(5),
            ),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            child: Image.asset(
              image,
              fit: BoxFit.contain,
              height: 40,
              width: 40,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: titleColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
