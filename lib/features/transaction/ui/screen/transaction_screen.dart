import 'package:flutter/material.dart';
import 'package:mizan_app/core/const/constants.dart';
import 'package:mizan_app/core/shared_widget/field_widget.dart';
import 'package:mizan_app/core/shared_widget/mizan_details_widget.dart';
import 'package:mizan_app/core/shared_widget/shared_button.dart';

class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  String? _selectedCurrency = 'Egypt (EGP)';
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _valueController = TextEditingController();
  double result = 0.0;

  void _convertToUSD() {
    double amount = double.tryParse(_valueController.text) ?? 0.0;
    result = amount / moneyFelow[_selectedCurrency]!;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SafeArea(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MizanDetailsWidget(title: "فى هذه الغرفه يمكنك تحويل العملات الى قيمتها الدولارية"),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            "اختر العمله المراد تحويلها",
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black, fontFamily: kfontStyle3),
                          ),
                        ),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: _selectedCurrency,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              contentPadding: EdgeInsets.symmetric(horizontal: 10),
                            ),
                            isExpanded: true,
                            dropdownColor: kPrimaryColor3,
                            style: TextStyle(color: Colors.black, fontFamily: kfontStyle1, fontSize: 20),
                            icon: Icon(Icons.arrow_downward),
                            items: items.map((country) => DropdownMenuItem(value: country, child: Text(country))).toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedCurrency = value;
                              });
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "من فضلك اختر العملة";
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Center(
                      child: SizedBox(
                        width: 180,
                        child: FieldWidget(
                          controller: _valueController,
                          hintText: "ادخل المبلغ",
                          keyboardType: TextInputType.number,
                          radius: 10,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Center(
                      child: SharedButton(
                        text: "تحويل",
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            setState(() {
                              _convertToUSD();
                            });
                          }
                        },
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      padding: EdgeInsets.all(25),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(width: 1.6, color: kPrimaryColor2),
                      ),
                      child: Text(
                        "$_selectedCurrency (${_valueController.text}) = ${result.toStringAsFixed(3)} USD",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 25, fontWeight: FontWeight.w400, color: Colors.black, fontFamily: kfontStyle3),
                      ),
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
