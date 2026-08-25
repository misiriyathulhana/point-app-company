class PointsHistoryModel {
  final String type;
  final String invoiceNo;
  final double amount;
  final double points;
  final double moneyValue;
  final String date;

  PointsHistoryModel({
    required this.type,
    required this.invoiceNo,
    required this.amount,
    required this.points,
    required this.moneyValue,
    required this.date,
  });

  factory PointsHistoryModel.fromJson(Map<String, dynamic> json) {
    return PointsHistoryModel(
      type: json['Type'],
      invoiceNo: json['InvoiceNo'],
      amount: (json['Amount'] as num).toDouble(),
      points: (json['Points'] as num).toDouble(),
      moneyValue: (json['MoneyValue'] as num).toDouble(),
      date: json['Date'],
    );
  }
}
