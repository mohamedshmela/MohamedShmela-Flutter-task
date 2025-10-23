import 'package:flutter/material.dart';
import 'package:it_legend_task/constants.dart';

class AdCard extends StatelessWidget {
  const AdCard({
    super.key,
    required this.title,
    required this.image,
    required this.isLiked,
    required this.inCart,
    required this.onTapCart,
    required this.onTapLike,
  });

  final String title;
  final String image;
  final bool isLiked;
  final bool inCart;
  final void Function() onTapCart;
  final void Function() onTapLike;

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Color.fromRGBO(0, 0, 0, 0.05);
    const salesColor = Color.fromRGBO(9, 15, 31, 0.7);
    const redColor = Color.fromRGBO(255, 65, 68, 1);
    const greyColor = Color.fromRGBO(95, 95, 95, 1);
    const cartColor = Color.fromRGBO(28, 27, 31, 1);
    const cartBorderColor = Color.fromRGBO(217, 217, 217, 1);
    return Container(
      width: 180,
      height: 430,
      decoration: BoxDecoration(
        border: BoxBorder.all(color: borderColor),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        children: [
          Container(
            height: 250,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: const BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(5),
                topRight: Radius.circular(5),
              ),
            ),
            child: Image.asset(image, fit: BoxFit.contain),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                Row(
                  children: [
                    Image.asset('assets/images/percent_vector.png', height: 19),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          color: blackColor,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    GestureDetector(
                      onTap: onTapLike,
                      child: Image.asset(
                        'assets/images/favorite.png',
                        color: isLiked ? redColor : null,
                      ),
                    ),
                    Expanded(
                      child: RichText(
                        textDirection: TextDirection.rtl,
                        locale: const Locale('ar'),

                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        text: const TextSpan(
                          style: TextStyle(
                            color: redColor,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          children: [
                            TextSpan(text: '32,000,000'),
                            TextSpan(text: 'جم'),
                            TextSpan(text: '/'),
                            TextSpan(
                              text: '60,000,000',
                              style: TextStyle(
                                color: greyColor,
                                fontSize: 14,
                                fontWeight: FontWeight.normal,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text(
                      '+3.3k ',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                        color: salesColor,
                      ),
                    ),
                    const Text(
                      'تم بيع ',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                        color: salesColor,
                      ),
                    ),
                    Image.asset(
                      'assets/images/fire.png',
                      height: 15,
                      color: salesColor,
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    Image.asset('assets/images/tmg.png', height: 30),
                    const SizedBox(width: 15),
                    GestureDetector(
                      onTap: onTapCart,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 5,
                          horizontal: 10,
                        ),
                        decoration: BoxDecoration(
                          border: BoxBorder.all(color: cartBorderColor),
                          borderRadius: BorderRadius.circular(5),
                          color: inCart ? Colors.lightGreenAccent : null,
                        ),
                        child: const Icon(
                          Icons.add_shopping_cart_rounded,
                          size: 20,
                          color: cartColor,
                        ),
                      ),
                    ),
                    const Spacer(),

                    Image.asset('assets/images/company_badge.png', height: 30),
                  ],
                ),
                const SizedBox(height: 6),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
