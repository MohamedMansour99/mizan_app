import 'package:flutter/material.dart';
import 'package:mizan_app/core/const/constants.dart';

class OperationWidget extends StatelessWidget {
  const OperationWidget({super.key, required this.title, required this.image, required this.ontap});
  final String title;
  final String image;
  final Function()? ontap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        margin: EdgeInsets.only(bottom: 10),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        decoration: BoxDecoration(color: kPrimaryColor3, borderRadius: BorderRadius.circular(20)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(fontSize: 24, fontFamily: kfontStyle1, fontWeight: FontWeight.w500, color: Colors.white),
              ),
            ),
            SizedBox(width: 10),
            CircleAvatar(radius: 35, backgroundImage: AssetImage(image)),
          ],
        ),
      ),
    );
  }
}
