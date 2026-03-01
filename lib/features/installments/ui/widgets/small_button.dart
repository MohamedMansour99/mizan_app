import 'package:flutter/material.dart';

class SmallButton extends StatelessWidget {
  const SmallButton({super.key, required this.title, required this.ontap, required this.color, required this.textColor});
  final String title;
  final void Function()? ontap;
  final Color color;
  final Color textColor;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onPressed: ontap,
      child: Text(title, style: TextStyle(color: textColor)),
    );
  }
}
