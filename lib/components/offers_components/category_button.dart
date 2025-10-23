import 'package:flutter/material.dart';

class CategoryButton extends StatelessWidget {
  const CategoryButton({
    super.key,
    required this.onPressed,
    required this.isActive,
    required this.text,
  });

  final void Function() onPressed;
  final bool isActive;
  final String text;

  @override
  Widget build(BuildContext context) {
    const categoriesActiveBorderColor = Color.fromRGBO(59, 76, 242, 0.1);
    const categoriesInactiveBorderColor = Color.fromRGBO(0, 0, 0, 0.1);
    const categoriesTextActiveColor = Color.fromRGBO(249, 91, 28, 1);
    const categoriesTextInactiveColor = Color.fromRGBO(9, 15, 31, 0.5);
    const categoriesActiveBackgroundColor = Color.fromRGBO(249, 91, 28, 0.05);
    const categoriesInactiveBackgroundColor = Color.fromRGBO(
      255,
      255,
      255,
      0.3,
    );

    return Row(
      children: [
        OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            side: BorderSide(
              color: isActive
                  ? categoriesActiveBorderColor
                  : categoriesInactiveBorderColor,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            foregroundColor: isActive
                ? categoriesTextActiveColor
                : categoriesTextInactiveColor,
            backgroundColor: isActive
                ? categoriesActiveBackgroundColor
                : categoriesInactiveBackgroundColor,
          ),
          child: Text(
            text,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}
