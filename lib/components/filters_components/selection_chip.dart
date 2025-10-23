import 'package:flutter/material.dart';
import 'package:it_legend_task/constants.dart';

class SelectionChip extends StatelessWidget {
  const SelectionChip({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  final String text;
  final bool isSelected;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 40,
          padding: const EdgeInsets.all(8),
          margin: const EdgeInsets.only(left: 15),
          decoration: BoxDecoration(
            color: isSelected ? lightBlueColor : Colors.white,
            borderRadius: BorderRadius.circular(50),
            border: BoxBorder.all(
              color: isSelected ? blueColor : borderColor,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Text(
            text,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              fontSize: 16,
              color: isSelected ? blueColor : greyColor,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
