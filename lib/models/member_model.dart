class MemberModel {
  final String regNo;
  final String memberName;
  final String mobileNo1;
  final String cardId;
  final String cardType;
  final String cardDescription;

  MemberModel({
    required this.regNo,
    required this.memberName,
    required this.mobileNo1,
    required this.cardId,
    required this.cardType,
    required this.cardDescription,
  });

  factory MemberModel.fromJson(Map<String, dynamic> json) {
    return MemberModel(
      regNo: json['RegNo'],
      memberName: json['MemberName'],
      mobileNo1: json['MobileNo1'],
      cardId: json['CardID'],
      cardType: json['CardType'],
      cardDescription: json['CardDescription'],
    );
  }
}
