import 'package:flutter/material.dart';
import 'package:mizan_app/core/const/constants.dart';
import 'package:mizan_app/core/routes/app_routes.dart';
import 'package:mizan_app/core/shared_widget/shared_button.dart';
import 'package:mizan_app/features/login/data/user.dart';
import 'package:mizan_app/core/shared_widget/field_widget.dart';
import 'package:bingo/bingo.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _nameController = TextEditingController();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _salaryController = TextEditingController();

  final TextEditingController _balanceController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? _selectedCountry;
  bool isObscure = false;
  bool isVisibility = false;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Center(
                      child: Text(
                        "ميزان",
                        style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, fontFamily: kfontStyle4, color: Colors.black),
                      ),
                    ),
                    Image.asset("assets/images/login.gif", height: 250, width: 250),
                    FieldWidget(controller: _nameController, labelText: "الاسم", keyboardType: TextInputType.text),
                    SizedBox(height: 10),
                    FieldWidget(controller: _emailController, labelText: "البريد الإلكتروني", keyboardType: TextInputType.emailAddress),
                    SizedBox(height: 10),
                    FieldWidget(
                      controller: _salaryController,
                      labelText: "الراتب الشهري",
                      keyboardType: TextInputType.number,
                      isObscure: isObscure,
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isObscure = !isObscure;
                          });
                        },
                        icon: isObscure ? Icon(Icons.visibility_off) : Icon(Icons.visibility),
                      ),
                    ),
                    SizedBox(height: 10),
                    FieldWidget(
                      controller: _balanceController,
                      labelText: "الرصيد البنكي",
                      isObscure: isVisibility,
                      keyboardType: TextInputType.number,
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isVisibility = !isVisibility;
                          });
                        },
                        icon: isVisibility ? Icon(Icons.visibility_off) : Icon(Icons.visibility),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(5)),
                      child: DropdownButtonFormField<String>(
                        isExpanded: true,
                        style: TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.bold),
                        dropdownColor: kPrimaryColor2,
                        decoration: InputDecoration(border: InputBorder.none),
                        borderRadius: BorderRadius.circular(10),
                        iconEnabledColor: Colors.green,
                        initialValue: _selectedCountry,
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
                    SizedBox(height: 20),
                    SharedButton(
                      text: "تسجيل",
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final user = User(
                            id: DateTime.now().millisecondsSinceEpoch.toString(),
                            name: _nameController.text.trim(),
                            email: _emailController.text.trim(),
                            country: _selectedCountry ?? 'مصر',
                            balance: double.tryParse(_balanceController.text) ?? 0.0,
                            salary: double.tryParse(_salaryController.text) ?? 0.0,
                          );
                          Bingo.mark("user", user);
                          _nameController.clear();
                          _emailController.clear();
                          _salaryController.clear();
                          _balanceController.clear();
                          setState(() {});
                          Navigator.of(context).pushReplacementNamed(AppRoutes.home.name, arguments: user);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "من فضلك تأكد من صحة إدخال البيانات",
                                style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              backgroundColor: kPrimaryColor2,
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
