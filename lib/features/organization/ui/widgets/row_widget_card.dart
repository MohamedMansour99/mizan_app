import 'package:flutter/material.dart';
import 'package:mizan_app/core/const/constants.dart';

class RowWidgetCard extends StatelessWidget {
  const RowWidgetCard({super.key, required this.image, required this.txt});
  final String image, txt;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(radius: 10, backgroundImage: AssetImage(image)),
        Text(
          txt,
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, fontFamily: kfontStyle3),
        ),
      ],
    );
  }
}
