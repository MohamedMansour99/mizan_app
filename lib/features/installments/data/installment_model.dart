class Installment {
  String installment, date, notes, id;

  Installment({required this.installment, required this.date, required this.id, required this.notes});

  Map<String, dynamic> toMap() {
    return {"installment": installment, "date": date, "id": id, "notes": notes};
  }

  factory Installment.fromMap(Map<String, dynamic> map) {
    return Installment(installment: map["installment"], date: map["date"], notes: map["notes"], id: map["id"]);
  }
}
