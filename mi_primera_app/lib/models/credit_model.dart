class CreditRecord {
  final String id;
  final String customerName;
  final String description;
  final double amount;
  final DateTime date;

  const CreditRecord({
    required this.id,
    required this.customerName,
    required this.description,
    required this.amount,
    required this.date,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerName': customerName,
      'description': description,
      'amount': amount,
      'date': date.toIso8601String(),
    };
  }

  factory CreditRecord.fromJson(Map<String, dynamic> json) {
    return CreditRecord(
      id: json['id'] as String,
      customerName: json['customerName'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
    );
  }
}
