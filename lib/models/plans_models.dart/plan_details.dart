import 'package:flutter/widgets.dart';

// this class describes what a planDetail should look like
class PlanDetails {
  // This named constructor is used when the planDetail will use an IconData
  PlanDetails.withIcon({
    required this.title,
    required this.icon,
    this.subtitle,
    this.subtitleColor,
  }) : svgPath = null;

  //This named constructor is used when the planDetail will use an SVG
  PlanDetails.withSvg({
    required this.title,
    required this.svgPath,
    this.subtitle,
    this.subtitleColor,
  }) : icon = null;

  String title;
  String? subtitle;
  Color? subtitleColor;
  String? svgPath;
  IconData? icon;
}
