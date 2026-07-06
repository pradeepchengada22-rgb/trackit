class Expense {
  final int? id;
  final String name;
  final int amount;
  final String category;

  Expense({
    this.id,
    required this.name,
    required this.amount,
    required this.category,
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json["id"],
      name: json["name"],
      amount: json["amount"],
      category: json["category"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "amount": amount,
      "category": category,
    };
  }
}