import 'package:flutter/material.dart';
import 'package:foodio/constants.dart';

class RedLargebutton extends StatelessWidget {
  final void Function()? onPressed;
  final Widget? child;
  final double setWidth;

  const RedLargebutton({
    super.key,
    required this.onPressed,
    required this.child,
    this.setWidth = 160, 
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        enableFeedback: false,
        backgroundColor: WidgetStateProperty.all(redColor),
        padding: WidgetStateProperty.all(
          EdgeInsets.symmetric(horizontal: setWidth, vertical: 15),
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
      child: child,
    );
  }
}