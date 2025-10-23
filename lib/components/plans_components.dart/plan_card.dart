import 'package:flutter/material.dart';
import 'package:it_legend_task/components/plans_components.dart/ribbon_label.dart';
import 'package:it_legend_task/constants.dart';

import 'package:it_legend_task/models/plans_models.dart/plan_details.dart';

import 'package:flutter_svg/flutter_svg.dart';

class PlanCard extends StatelessWidget {
  const PlanCard({
    super.key,
    required this.isSelected,
    required this.planName,
    required this.planDetails,
    this.views,
    this.ribbonLabel,
    required this.onTapCheckBox,
  });

  final bool isSelected;
  final String planName;
  final List<PlanDetails> planDetails;
  final int? views;
  final RibbonLabel? ribbonLabel;
  final void Function(bool?)? onTapCheckBox;

  @override
  Widget build(BuildContext context) {
    double textSize = 16;
    double innerHeight = 12;
    double viewsBoxRadius = 40;
    double viewsBoxHeight = 50;
    double viewsBoxWidth = 90;

    /*
    this underLinedText function was made because the normal underline
    using decoration doesn't allow you to control the distance
    between it and the text itself
    */
    Widget underLinedText({
      required String text,
      required double lineHeight,
      required double lineWidth,
      required Color color,
      TextStyle? textStyle,
      double? lineleft,
      double? lineTop,
      double? lineRight,
      double? lineBottom,
    }) {
      return Stack(
        children: [
          Text(text, style: textStyle),
          Positioned(
            left: lineleft,
            top: lineTop,
            right: lineRight,
            bottom: lineBottom,
            child: Container(
              height: lineHeight,
              width: lineWidth,
              color: color,
            ),
          ),
        ],
      );
    }

    final moneyTextStyle = TextStyle(
      color: orangeColor,
      fontSize: textSize,
      fontWeight: FontWeight.bold,
    );

    return Stack(
      alignment: Alignment.topRight,
      //we need the ribbon to go outside the Container
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          margin: ribbonLabel != null ? const EdgeInsets.only(top: 10) : null,
          decoration: BoxDecoration(
            border: BoxBorder.all(color: borderColor),
            borderRadius: BorderRadius.circular(10),
          ),

          child: Column(
            children: [
              Row(
                children: [
                  Row(
                    children: [
                      underLinedText(
                        text: 'ج.م',
                        textStyle: moneyTextStyle,
                        lineHeight: 2.5,
                        lineWidth: 9,
                        color: orangeColor,
                        lineBottom: 3,
                        lineleft: 4,
                      ),
                      underLinedText(
                        text: '3,000',
                        textStyle: moneyTextStyle,
                        lineHeight: 2.5,
                        lineWidth: 50,
                        color: orangeColor,
                        lineBottom: 3,
                      ),
                    ],
                  ),

                  const Spacer(),
                  Text(
                    planName,
                    style: TextStyle(
                      fontSize: textSize,
                      color: isSelected ? darkBlueColor : blackColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Checkbox(
                    value: isSelected,
                    onChanged: onTapCheckBox,
                    activeColor: darkBlueColor,
                    side: const BorderSide(color: blackColor, width: 2),
                  ),
                ],
              ),
              SizedBox(height: innerHeight),
              const Divider(color: borderColor),
              SizedBox(height: innerHeight),
              Row(
                children: [
                  //not all planCards have views Container
                  if (views != null)
                    Column(
                      children: [
                        Container(
                          height: viewsBoxHeight,
                          width: viewsBoxWidth,
                          decoration: BoxDecoration(
                            color: lightGreenColor,
                            border: const Border(
                              bottom: BorderSide.none,
                              top: BorderSide(
                                color: darkGreenColor,
                                width: 1.5,
                              ),
                              left: BorderSide(
                                color: darkGreenColor,
                                width: 1.5,
                              ),
                              right: BorderSide(
                                color: darkGreenColor,
                                width: 1.5,
                              ),
                            ),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(viewsBoxRadius),
                              topRight: Radius.circular(viewsBoxRadius),
                            ),
                          ),

                          alignment: Alignment.bottomCenter,
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text(
                            views.toString(),
                            style: const TextStyle(
                              color: darkGreenColor,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        underLinedText(
                          text: 'ضعف عدد',
                          textStyle: const TextStyle(
                            fontSize: 16,
                            color: blackColor,
                          ),
                          lineHeight: 1.2,
                          lineWidth: 100,
                          color: blackColor,
                          lineBottom: 2,
                        ),
                        underLinedText(
                          text: 'المشاهدات',
                          textStyle: const TextStyle(
                            fontSize: 16,
                            color: blackColor,
                          ),
                          lineHeight: 1.2,
                          lineWidth: 100,
                          color: blackColor,
                          lineBottom: 2,
                        ),
                      ],
                    ),
                  Expanded(
                    child: Column(
                      children: [
                        // creating planDetails regardless to their number.
                        for (PlanDetails detail in planDetails)
                          Column(
                            children: [
                              Row(
                                children: [
                                  const Spacer(),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        detail.title,
                                        style: TextStyle(
                                          fontSize: textSize,
                                          color: blackColor,

                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      // not all planDetails have subtitle
                                      if (detail.subtitle != null)
                                        Text(
                                          detail.subtitle!,
                                          style: TextStyle(
                                            fontSize: textSize,
                                            color:
                                                detail.subtitleColor ??
                                                orangeColor,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(width: 8),
                                  //viewing the svg icon if it's used
                                  if (detail.svgPath != null)
                                    SvgPicture.asset(
                                      detail.svgPath!,
                                      height: 18,
                                    ),
                                  // viewing the IconData icon if it's used
                                  if (detail.icon != null)
                                    Icon(detail.icon, color: blackColor),
                                ],
                              ),
                              if (detail != planDetails.last)
                                SizedBox(height: innerHeight),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (ribbonLabel != null)
          Positioned(top: -10, right: 0, child: ribbonLabel!),
      ],
    );
  }
}
