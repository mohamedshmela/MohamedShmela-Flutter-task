import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:it_legend_task/constants.dart';

// This class is responsible for customizing the NavigationBarDestination
// so that the underline is under both the label and the icon
class NavigationBarItem extends StatelessWidget {
  const NavigationBarItem({
    super.key,
    required this.isSelected,
    required this.iconPath,
    required this.label,
    this.color,
  });

  final bool isSelected;
  final String iconPath;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return NavigationDestination(
      icon: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        decoration: isSelected == false
            ? null
            : BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: BoxBorder.fromLTRB(
                  bottom: const BorderSide(color: Colors.black),
                ),
              ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 15),
            SvgPicture.asset(iconPath),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color ?? (isSelected ? blackColor : greyColor),
              ),
            ),
          ],
        ),
      ),
      label: '',
    );
  }
}
