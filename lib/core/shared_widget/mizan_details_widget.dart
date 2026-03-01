import 'package:flutter/material.dart';
import 'package:mizan_app/core/const/constants.dart';

class MizanDetailsWidget extends StatelessWidget {
  const MizanDetailsWidget({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "    ميزان",
          style: TextStyle(fontSize: 40, fontFamily: kfontStyle4, color: Colors.black),
        ),
        SizedBox(height: 7),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(radius: 25, backgroundImage: AssetImage("assets/images/logo2.png")),
            SizedBox(width: 8),
            Expanded(
              child: Container(
                padding: EdgeInsets.only(left: 8, right: 8, top: 8, bottom: 30),
                margin: EdgeInsets.only(top: 30),
                decoration: BoxDecoration(
                  color: kPrimaryColor2,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25),
                    bottomLeft: Radius.circular(25),
                  ),
                ),
                child: Text(
                  title,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500, color: Colors.black, fontFamily: kfontStyle2),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
