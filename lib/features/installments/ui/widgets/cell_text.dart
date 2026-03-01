import 'package:flutter/material.dart';

class CellText extends StatelessWidget {
  const CellText({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center, style: TextStyle(fontSize: 16));
  }
}
