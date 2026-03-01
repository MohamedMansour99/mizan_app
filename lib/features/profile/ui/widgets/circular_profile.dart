import 'package:flutter/material.dart';
import 'package:mizan_app/core/const/constants.dart';

class CircularProfile extends StatelessWidget {
  const CircularProfile({super.key, required this.totle});
  final double totle;
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 90,
          height: 90,
          child: CircularProgressIndicator(value: 1, strokeWidth: 7, valueColor: AlwaysStoppedAnimation(Colors.blueGrey[200])),
        ),
        SizedBox(
          width: 90,
          height: 90,
          child: CircularProgressIndicator(value: 0.65, strokeWidth: 7, valueColor: AlwaysStoppedAnimation(kPrimaryColor)),
        ),
        Text(
          totle.toStringAsFixed(1),
          style: TextStyle(fontFamily: kfontStyle1, fontSize: 22, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
