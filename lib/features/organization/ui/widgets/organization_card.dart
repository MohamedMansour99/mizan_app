import 'package:flutter/material.dart';
import 'package:mizan_app/core/const/constants.dart';
import 'package:mizan_app/features/organization/ui/widgets/circular_stack_widget.dart';

class OrganizationCard extends StatelessWidget {
  const OrganizationCard({super.key, required this.title, required this.percentage, required this.totle, required this.widget});
  final String title;
  final double percentage;
  final double totle;
  final Widget widget;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ScreenSize.width / 2,
      height: ScreenSize.height / 2.1,
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.only(top: 40, right: 8, left: 8, bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: BoxBorder.all(color: kPrimaryColor2, width: 2),
      ),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, fontFamily: kfontStyle3),
          ),
          SizedBox(height: 20),
          CircularStackWidget(percentage: percentage, totle: totle),
          SizedBox(height: 20),
          widget,
        ],
      ),
    );
  }
}
