import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  CustomButton({this.onTap, super.key,  this.text,  this.color});
  VoidCallback? onTap;
  final String? text;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onTap, child: Container());
  }
}
