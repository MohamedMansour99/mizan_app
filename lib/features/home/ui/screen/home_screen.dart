import 'package:bingo/bingo.dart';
import 'package:flutter/material.dart';
import 'package:mizan_app/core/const/constants.dart';
import 'package:mizan_app/core/routes/app_routes.dart';
import 'package:mizan_app/core/shared_widget/mizan_details_widget.dart';
import 'package:mizan_app/features/home/ui/widget/operation_widget.dart';
import 'package:mizan_app/features/login/data/user.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    User? user = Bingo.call<User>("user");
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MizanDetailsWidget(title: "اهلا بك في الميزان يا ${user?.name}"),
                  OperationWidget(
                    title: "حساب تحويل العملات الي الدولار",
                    image: "assets/images/dolar.png",
                    ontap: () {
                      Navigator.of(context).pushNamed(AppRoutes.transaction.name);
                    },
                  ),
                  OperationWidget(
                    title: "عرض الاقساط و مواعيدها",
                    image: "assets/images/aqsat.jpg",
                    ontap: () {
                      Navigator.of(context).pushNamed(AppRoutes.installment.name);
                    },
                  ),
                  OperationWidget(
                    title: "تنظيم المصروفات بالنسبه لدخلك الشهري",
                    image: "assets/images/masrouf.png",
                    ontap: () {
                      Navigator.of(context).pushNamed(AppRoutes.organization.name);
                    },
                  ),
                  OperationWidget(
                    title: "البيانات الشخصيه",
                    image: "assets/images/data.jpg",
                    ontap: () {
                      Navigator.of(context).pushNamed(AppRoutes.profile.name);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
