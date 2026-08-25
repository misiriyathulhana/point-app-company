import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:voucher_company/models/offer_model.dart';
import 'package:voucher_company/models/member_model.dart';
import 'package:voucher_company/models/points_history_model.dart';
import 'package:voucher_company/models/voucher_model.dart';



class ApiServiceFixed {
  static const String baseUrl =
      "http://ultrasoftedappal-001-site8.anytempurl.com";

  static const String offersApi = "$baseUrl/api/offers";

  // ================= GET OFFERS =================
  static Future<List<OfferModel>> getOffers() async {
    final response = await http.get(Uri.parse("$offersApi/list"));
    final data = jsonDecode(response.body);

    if (data['Status'] == true) {
      return (data['Offers'] as List)
          .map((e) => OfferModel.fromJson(e))
          .toList();
    }
    return [];
  }

  // ================= ADD OFFER =================
  static Future<bool> addOffer({
  required String offerName,
  required String offerDesc,
  required DateTime startDate,
  required DateTime endDate,
  required File imageFile,
  String offerLink = "",
}) async {
  final uri = Uri.parse("$baseUrl/api/offers/create");
  final request = http.MultipartRequest("POST", uri);

  request.fields.addAll({
    "offerName": offerName,
    "offerDesc": offerDesc,
    "StartDate": startDate.toString().split(' ')[0],
    "endDate": endDate.toString().split(' ')[0],
    "offerLink": offerLink,
  });

  request.files.add(
    await http.MultipartFile.fromPath("image", imageFile.path),
  );

  final response = await request.send();
  final body = await response.stream.bytesToString();

  print("STATUS: ${response.statusCode}");
  print("BODY: $body");

  final data = jsonDecode(body);

  return response.statusCode == 200 && data['Status'] == true;
}

  // ================= DELETE OFFER =================
  static Future<bool> deleteOffer(String offerId) async {
    final uri = Uri.parse("$offersApi/delete/$offerId");
    final response = await http.delete(uri);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['Status'] == true;
    }
    return false;
  }

  // ================= MEMBER DETAILS =================
  static Future<MemberModel?> getMember(String input) async {
    final response =
        await http.get(Uri.parse("$baseUrl/api/members/get/$input"));

    final data = jsonDecode(response.body);

    if (data['Status'] == true) {
      return MemberModel.fromJson(data);
    }
    return null;
  }

  // ================= POINTS HISTORY =================
  static Future<List<PointsHistoryModel>> getPointsHistory(
      String input) async {
    final response = await http.get(
      Uri.parse("$baseUrl/api/transpoints/history/$input"),
    );

    final data = jsonDecode(response.body);

    if (data['Status'] == true) {
      return (data['History'] as List)
          .map((e) => PointsHistoryModel.fromJson(e))
          .toList();
    }
    return [];
  }
  // ================= VOUCHER LIST =================
static Future<List<VoucherModel>> getVoucherList(String memberId) async {
  final response = await http.get(
    Uri.parse('$baseUrl/api/coupen/list-all/$memberId'),
  );

  if (response.statusCode == 200) {
    final Map<String, dynamic> data = jsonDecode(response.body);

    if (data['Status'] == true) {
      return (data['Vouchers'] as List)
          .map((e) => VoucherModel.fromJson(e))
          .toList();
    }
  }
  return [];
}
// ================= POINT CHECK / ADD =================
static Future<Map<String, dynamic>> checkOrAddPoints({
  required String invoiceNo,
  String? memberId,
  String? mobileNo,
  required double billAmount,
  required DateTime deviceDateTime,
}) async {
  final response = await http.post(
    Uri.parse('$baseUrl/api/admin/points/check-or-add'),
    headers: {
      'Content-Type': 'application/json',
    },
    body: jsonEncode({
      "InvoiceNo": invoiceNo,
      "MemberID": memberId,
      "MobileNo": mobileNo,
      "BillAmount": billAmount,
      "DeviceDateTime": deviceDateTime.toIso8601String(),
    }),
  );

  return jsonDecode(response.body);
}





}

