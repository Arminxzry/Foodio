import 'package:flutter/material.dart';

class RhombusContainer extends StatelessWidget {
  final Widget child;
  final Color color;
  final double? height;
  final double? width;
  const RhombusContainer({
    super.key,
    required this.child,
    required this.color,
    this.height,
    this.width = 55,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: 0.785398, // 45 degrees in radians
      child: Container(
        height: height ?? 55,
        width: width ?? 55,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
        child: Transform.rotate(angle: -0.785398, child: child),
      ),
    );
  }
}
