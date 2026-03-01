class User {
  String name, email, country,id;
  double balance , salary;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.country,
    required this.balance,
    required this.salary,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'country': country,
      'balance': balance,
      'salary': salary,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],    
      name: map['name'],
      email: map['email'],
      country: map['country'],
      balance: map['balance'],
      salary: map['salary'],
    );
  }
}

