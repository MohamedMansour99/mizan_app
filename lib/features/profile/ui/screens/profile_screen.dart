import 'package:bingo/bingo.dart';
import 'package:flutter/material.dart';
import 'package:mizan_app/core/const/constants.dart';
import 'package:mizan_app/core/helper/data_base_helper.dart';
import 'package:mizan_app/core/routes/app_routes.dart';
import 'package:mizan_app/core/shared_widget/field_widget.dart';
import 'package:mizan_app/features/installments/ui/widgets/small_button.dart';
import 'package:mizan_app/features/login/data/user.dart';
import 'package:mizan_app/features/profile/ui/widgets/circular_profile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late User? user;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String? _selectedCountry;

  void _showEditDialog() {
    _selectedCountry = user?.country;
    final nameController = TextEditingController(text: user?.name);
    final emailController = TextEditingController(text: user?.email);
    final balanceController = TextEditingController(text: user?.balance.toString());
    final salaryController = TextEditingController(text: user?.salary.toString());

    showDialog(
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            backgroundColor: kPrimaryColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Center(child: Text("تعديل البيانات الشخصية")),
            content: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FieldWidget(controller: nameController, labelText: "الاسم"),
                    SizedBox(height: 10),
                    FieldWidget(controller: emailController, labelText: "البريد الإلكتروني"),
                    SizedBox(height: 10),
                    FieldWidget(controller: balanceController, labelText: "الحساب البنكي", keyboardType: TextInputType.number),
                    SizedBox(height: 10),
                    FieldWidget(controller: salaryController, labelText: "الراتب الشهري", keyboardType: TextInputType.number),
                    SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(5)),
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedCountry,
                        decoration: InputDecoration(border: InputBorder.none),
                        style: TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.bold),
                        dropdownColor: kPrimaryColor2,
                        borderRadius: BorderRadius.circular(10),
                        iconEnabledColor: Colors.green,
                        hint: Text("اختر بلدك"),
                        items: items1.map((value) => DropdownMenuItem<String>(value: value, child: Text(value))).toList(),
                        onChanged: (newValue) {
                          setState(() {
                            _selectedCountry = newValue;
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "من فضلك اختر الدولة";
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SmallButton(title: "إلغاء", ontap: () => Navigator.pop(context), color: Colors.white, textColor: Colors.black),
                  SmallButton(
                    title: "حفظ",
                    ontap: () {
                      if (_formKey.currentState!.validate()) {
                        user = User(
                          id: user?.id ?? "",
                          name: nameController.text,
                          email: emailController.text,
                          country: _selectedCountry ?? "مصر",
                          balance: double.tryParse(balanceController.text) ?? 0,
                          salary: double.tryParse(salaryController.text) ?? 0,
                        );
                        Bingo.remark("user", user);
                        user = Bingo.call<User>("user");
                        setState(() {});
                        Navigator.pop(context);
                      }
                    },
                    color: kPrimaryColor3,
                    textColor: Colors.white,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    user = Bingo.call<User>("user");
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "    ميزان",
                        style: TextStyle(fontSize: 40, fontFamily: kfontStyle4, color: Colors.black),
                      ),
                      SmallButton(
                        title: "تسجيل خروج",
                        ontap: () {
                          Bingo.clear();
                          DataBaseHelper.instance.clearInstallment();
                          Navigator.of(context).popAndPushNamed(AppRoutes.splash.name);
                        },
                        color: kPrimaryColor3,
                        textColor: Colors.white,
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.topCenter,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 70),
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(color: kPrimaryColor2, borderRadius: BorderRadius.circular(20)),
                          child: Column(
                            children: [
                              SizedBox(height: 70),
                              Text(
                                user?.name ?? "",
                                style: TextStyle(fontFamily: kfontStyle2, fontSize: 18, fontWeight: FontWeight.w500),
                              ),
                              SizedBox(height: 30),
                              Text(user?.email ?? "", style: TextStyle(fontFamily: kfontStyle2)),
                              SizedBox(height: 30),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                                decoration: BoxDecoration(color: kPrimaryColor3, borderRadius: BorderRadius.circular(20)),
                                child: Text(
                                  user?.country ?? "",
                                  style: TextStyle(fontFamily: kfontStyle2, fontSize: 18, fontWeight: FontWeight.w500),
                                ),
                              ),
                              SizedBox(height: 30),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Column(
                                    children: [
                                      CircularProfile(totle: user?.balance ?? 0),
                                      SizedBox(height: 5),
                                      Text("الحساب البنكي"),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      CircularProfile(totle: user?.salary ?? 0),
                                      SizedBox(height: 5),
                                      Text("الراتب الشهري"),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 30),
                              ElevatedButton(
                                onPressed: _showEditDialog,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: kPrimaryColor,
                                  foregroundColor: Colors.black,
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                ),
                                child: Text("تعديل", style: TextStyle(fontFamily: kfontStyle3, fontSize: 20)),
                              ),
                              SizedBox(height: 30),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: 0,
                        child: CircleAvatar(
                          radius: 70,
                          backgroundColor: kPrimaryColor2,
                          child: CircleAvatar(radius: 60, backgroundImage: AssetImage("assets/images/slogan.gif")),
                        ),
                      ),
                    ],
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
