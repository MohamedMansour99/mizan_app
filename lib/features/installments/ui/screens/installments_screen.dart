import 'package:flutter/material.dart';
import 'package:mizan_app/core/const/constants.dart';
import 'package:mizan_app/core/helper/data_base_helper.dart';
import 'package:mizan_app/core/shared_widget/field_widget.dart';
import 'package:mizan_app/core/shared_widget/mizan_details_widget.dart';
import 'package:mizan_app/features/installments/data/installment_model.dart';
import 'package:mizan_app/features/installments/ui/widgets/cell_text.dart';
import 'package:mizan_app/features/installments/ui/widgets/small_button.dart';

class InstallmentsScreen extends StatefulWidget {
  const InstallmentsScreen({super.key});

  @override
  State<InstallmentsScreen> createState() => _InstallmentsScreenState();
}

class _InstallmentsScreenState extends State<InstallmentsScreen> {
  List<Installment> _installments = [];
  final TextEditingController _installmentController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _showDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            backgroundColor: Colors.white,
            title: Text("اضافه القسط الشهري"),
            content: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FieldWidget(controller: _installmentController, labelText: 'القسط الشهري'),
                  SizedBox(height: 10),
                  FieldWidget(controller: _dateController, labelText: 'الميعاد'),
                  SizedBox(height: 10),

                  FieldWidget(controller: _notesController, labelText: 'ملاحظات'),
                ],
              ),
            ),
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SmallButton(
                    title: "الغاء",
                    ontap: () {
                      Navigator.pop(context);
                      _dateController.clear();
                      _installmentController.clear();
                      _notesController.clear();
                    },
                    color: Colors.white,
                    textColor: Colors.black,
                  ),
                  SmallButton(
                    title: "اضافة",
                    ontap: () {
                      if (_formKey.currentState!.validate()) {
                        final addInstallment = Installment(
                          installment: _installmentController.text,
                          date: _dateController.text,
                          id: DateTime.now().microsecond.toString(),
                          notes: _notesController.text,
                        );
                        DataBaseHelper.instance.creatInstallment(addInstallment);
                        _getInstallments();
                        _dateController.clear();
                        _installmentController.clear();
                        _notesController.clear();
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

  Future<void> _getInstallments() async {
    List<Installment> data = await DataBaseHelper.instance.getInstallments();
    setState(() {
      _installments = data;
    });
  }

  @override
  void initState() {
    _getInstallments();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            _showDialog();
          },
          backgroundColor: kPrimaryColor3,
          foregroundColor: Colors.white,
          child: Icon(Icons.add),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  MizanDetailsWidget(title: "في هذه الغرفه يتم عرض او اضافه او حذف الاقساط الملتزم بها حاليا"),
                  _installments.isEmpty
                      ? Column(
                          children: [
                            Text(
                              "ليس لديك اي قسط بعد",
                              style: TextStyle(letterSpacing: 2, color: kPrimaryColor2, fontSize: 25, fontWeight: FontWeight.w700),
                            ),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(25),
                              child: Image.asset("assets/images/no_quest.gif", fit: BoxFit.contain),
                            ),
                          ],
                        )
                      : Table(
                          border: TableBorder.all(),
                          children: [
                            TableRow(
                              children: ['القسط الشهري', 'الميعاد', 'ملاحظات']
                                  .map(
                                    (txt) => Text(
                                      txt,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                    ),
                                  )
                                  .toList(),
                            ),
                            ..._installments.map(
                              (e) => TableRow(
                                children: [
                                  CellText(title: e.installment),
                                  CellText(title: e.date),
                                  CellText(title: e.notes),
                                ],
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
