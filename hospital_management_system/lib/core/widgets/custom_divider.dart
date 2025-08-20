import 'package:flutter/material.dart';

class CustomDivider extends StatelessWidget {
  final double? thickness;
  final double? indent;
  final double? endIndent;
  final Color? color;
  final double? height;

  const CustomDivider({
    super.key,
    this.thickness,
    this.indent,
    this.endIndent,
    this.color,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Divider(
      thickness: thickness ?? 1,
      indent: indent,
      endIndent: endIndent,
      color: color ?? Colors.grey.shade300,
      height: height ?? 1,
    );
  }
}
