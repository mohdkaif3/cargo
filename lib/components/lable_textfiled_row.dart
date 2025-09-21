import 'package:flutter/material.dart';
import 'my_textfield.dart';

class LabeledTextFieldRow extends StatelessWidget {
  final Widget label;
  final String hintText;
  final double spacing;

  const LabeledTextFieldRow({
    super.key,
    required this.label,
    required this.hintText,
    this.spacing = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        label,
        SizedBox(width: spacing),
        Expanded(
          child: MyTextField(hintText: hintText),
        ),
      ],
    );
  }
}
