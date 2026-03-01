import 'package:bingo/bingo.dart';
import 'package:flutter/material.dart';
import 'package:mizan_app/core/const/constants.dart';
import 'package:mizan_app/core/shared_widget/mizan_details_widget.dart';
import 'package:mizan_app/features/login/data/user.dart';
import 'package:mizan_app/features/organization/ui/widgets/organization_card.dart';
import 'package:mizan_app/features/organization/ui/widgets/row_widget_card.dart';

class OrganizationScreen extends StatefulWidget {
  const OrganizationScreen({super.key});

  @override
  State<OrganizationScreen> createState() => _OrganizationScreenState();
}

class _OrganizationScreenState extends State<OrganizationScreen> {
  @override
  Widget build(BuildContext context) {
    User? user = Bingo.call<User>("user");
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                MizanDetailsWidget(title: "في هذه الصفحة يتم عرض افضل نسبة لتنظيم مصروفات من خلال مرتبك"),
                Container(
                  width: ScreenSize.width / 2,
                  padding: EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(color: kPrimaryColor4, borderRadius: BorderRadius.circular(20)),
                  child: Text(
                    "${user?.salary.round()}",
                    textAlign: TextAlign.center,
                    style: TextStyle(letterSpacing: 2, fontFamily: kfontStyle1, fontSize: 30, color: Colors.white, fontWeight: .bold),
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      OrganizationCard(
                        title: "مصروفاتك الاساسية الثابتة",
                        percentage: 0.5,
                        totle: (user!.salary / 2),
                        widget: Column(
                          children: [
                            RowWidgetCard(image: "assets/images/l1.png", txt: " فواتير الكهرباء والمياه"),
                            SizedBox(height: 5),
                            RowWidgetCard(image: "assets/images/l2.png", txt: " مصاريف التعليم"),
                            SizedBox(height: 5),
                            RowWidgetCard(image: "assets/images/l3.png", txt: " الرعاية الصحية"),
                            SizedBox(height: 5),
                            RowWidgetCard(image: "assets/images/l4.png", txt: " النقل"),
                            SizedBox(height: 5),
                            RowWidgetCard(image: "assets/images/l44.png", txt: " الاتصالات"),
                          ],
                        ),
                      ),
                      OrganizationCard(
                        title: "مصروفاتك الشخصية المتغيرة",
                        percentage: 0.3,
                        totle: (user.salary * 30 / 100),
                        widget: Column(
                          children: [
                            RowWidgetCard(image: "assets/images/l4.png", txt: " التسوق"),
                            SizedBox(height: 5),
                            RowWidgetCard(image: "assets/images/l5.png", txt: " الأنشطة الترفيهية"),
                            SizedBox(height: 5),
                            RowWidgetCard(image: "assets/images/l7.png", txt: " الرحلات"),
                            SizedBox(height: 5),
                            RowWidgetCard(image: "assets/images/l8.png", txt: " الهدايا"),
                          ],
                        ),
                      ),

                      OrganizationCard(
                        title: "الادخارات و الاستثمارات",
                        percentage: 0.2,
                        totle: (user.salary * 20 / 100),
                        widget: Column(
                          children: [
                            RowWidgetCard(image: "assets/images/l9.png", txt: " زيادة المدخرات"),
                            SizedBox(height: 5),
                            RowWidgetCard(image: "assets/images/l10.png", txt: " تعجيل سداد الديون"),
                            SizedBox(height: 5),
                            RowWidgetCard(image: "assets/images/l10.png", txt: " حالات الطوارئ"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
