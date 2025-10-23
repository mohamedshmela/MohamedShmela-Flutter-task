import 'package:flutter/material.dart';

final lightPinkColor = const Color.fromRGBO(255, 219, 219, 1);
final pinkColor = const Color.fromRGBO(255, 65, 68, 1);

//This custom painter is responsible for creating the ribbon shape
class RibbonLabel extends StatelessWidget {
  const RibbonLabel({
    super.key,
    required this.text,
    required this.height,
    required this.width,
    this.paddingLeft = 0,
    this.paddingTop = 0,
    this.paddingRight = 0,
    this.paddingBottom = 0,
  });

  final String text;
  final double height;
  final double width;
  final double paddingLeft;
  final double paddingTop;
  final double paddingRight;
  final double paddingBottom;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: RibbonPainter(),
      child: Container(
        padding: EdgeInsets.only(
          top: paddingTop,
          bottom: paddingBottom,
          right: paddingRight,
          left: paddingLeft,
        ),
        alignment: Alignment.center,
        width: width,
        height: height,
        child: Text(
          text,
          style: TextStyle(
            color: pinkColor,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
          textDirection: TextDirection.rtl,
        ),
      ),
    );
  }
}

class RibbonPainter extends CustomPainter {
  RibbonPainter({this.radius = 5});
  final double radius;
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = lightPinkColor;
    final path = Path();
    //starting from the point where the left side is shifted towards inside with 15 pixels
    path.moveTo(15, size.height / 2);
    path.lineTo(0, 0);
    path.lineTo(size.width - radius, 0);
    path.arcToPoint(
      Offset(size.width, radius),
      radius: Radius.circular(radius),
      clockwise: true,
    );
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
