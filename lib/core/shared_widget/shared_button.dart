import 'package:flutter/material.dart';
import 'package:mizan_app/core/const/constants.dart';

class SharedButton extends StatelessWidget {
  const SharedButton({super.key, required this.text, required this.onPressed});
  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
        
      style: ElevatedButton.styleFrom(
        backgroundColor: kPrimaryColor3,
        foregroundColor: Colors.black,
        padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(text, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
    );
  }
}
