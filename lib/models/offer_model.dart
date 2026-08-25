class OfferModel {
  final String offerId;
  final String offerName;
  final String offerDesc;
  final String offerStatus;
  final String? offerImage;
  final DateTime startDate;
  final DateTime endDate;
  final String offerLink;


  OfferModel({
    required this.offerId,
    required this.offerName,
    required this.offerDesc,
    required this.offerStatus,
    required this.startDate,
    required this.endDate,
    required this.offerLink,
    this.offerImage,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      offerId: json['offerID'], // backend key stays SAME
      offerName: json['offerName'],
      offerDesc: json['offerDesc'],
      offerStatus: json['offerStatus'],
      offerLink: json['offerLink'] ?? "",
      offerImage: json['offerImage'],
      startDate: DateTime.parse(json['StartDate']),
      endDate: DateTime.parse(json['endDate']),
    );
  }
}
