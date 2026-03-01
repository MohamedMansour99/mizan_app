import 'package:flutter/material.dart';
import 'package:mizan_app/core/const/constants.dart';

class CircularStackWidget extends StatelessWidget {
  const CircularStackWidget({super.key, required this.percentage, required this.totle});
  final double percentage;
  final double totle;
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 110,
          height: 110,
          child: CircularProgressIndicator(value: 1, strokeWidth: 5, valueColor: AlwaysStoppedAnimation(kPrimaryColor2)),
        ),
        SizedBox(
          width: 110,
          height: 110,
          child: CircularProgressIndicator(value: percentage, strokeWidth: 5, valueColor: AlwaysStoppedAnimation(kPrimaryColor3)),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "${(percentage * 100).toStringAsFixed(1)}%",
              style: TextStyle(fontFamily: kfontStyle1, fontSize: 25, fontWeight: FontWeight.w700),
            ),
            Text(
              totle.toStringAsFixed(1),
              style: TextStyle(color: kPrimaryColor2, fontFamily: kfontStyle1, fontSize: 22, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ],
    );
  }
}
