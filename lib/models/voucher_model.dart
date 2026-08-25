class VoucherModel {
  final String voucherId;
  final String memberId;
  final String memberName;
  final double voucherValue;
  final String status;
  final String createdDate;
  final String? redeemedDate;

  VoucherModel({
    required this.voucherId,
    required this.memberId,
    required this.memberName,
    required this.voucherValue,
    required this.status,
    required this.createdDate,
    this.redeemedDate,
  });

  factory VoucherModel.fromJson(Map<String, dynamic> json) {
    return VoucherModel(
      voucherId: json['VoucherID'].toString(),
      memberId: json['MemberID'].toString(),
      memberName: json['MemberName'].toString(),
      voucherValue: (json['VoucherValue'] as num).toDouble(),
      status: json['Status'].toString(),
      createdDate: json['CreatedDate'].toString(),
      redeemedDate: json['RedeemedDate']?.toString(),
    );
  }
}
