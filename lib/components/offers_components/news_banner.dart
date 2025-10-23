import 'package:flutter/material.dart';

class NewsBanner extends StatelessWidget {
  const NewsBanner({super.key});

  @override
  Widget build(BuildContext context) {
    const blackColor = Color.fromRGBO(9, 15, 31, 1);
    const greenColor = Color.fromRGBO(58, 129, 63, 1);

    const newsBannerColor = Color.fromRGBO(249, 91, 28, 0.05);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: newsBannerColor,
        borderRadius: BorderRadius.circular(5),
      ),

      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '! لاي عرض تطلبه دلوقتي',
            style: TextStyle(color: blackColor, fontSize: 13),
          ),
          Spacer(),
          Text(
            'شحن مجاني',
            style: TextStyle(color: greenColor, fontWeight: FontWeight.bold),
          ),
          Icon(Icons.check, color: greenColor, fontWeight: FontWeight.bold),
        ],
      ),
    );
  }
}
