import 'package:flutter/material.dart';
import 'package:foodio/constants.dart';
import 'package:flutter/gestures.dart';

class TermsOfUse extends StatelessWidget {
  const TermsOfUse({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: "I agree to the ",
        style: mediumtext?.copyWith(color: Colors.grey, fontSize: 14),
        children: [
          TextSpan(
            text: "Terms of Service ",
            style: mediumtext?.copyWith(color: redColor, fontSize: 14),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                //Open terms of service link
              },
          ),
          TextSpan(
            text: "and\n",
            style: mediumtext?.copyWith(color: Colors.grey, fontSize: 14),
          ),
          TextSpan(
            text: "Privacy Policy",
            style: mediumtext?.copyWith(color: redColor, fontSize: 14),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                //Open privacy policy link
              },
          ),
        ],
      ),
    );
  }
}
