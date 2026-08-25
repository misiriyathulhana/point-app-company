import 'package:flutter/material.dart';
import 'package:voucher_company/screens/api_service_fixed.dart';

class PointCheckScreen extends StatefulWidget {
  const PointCheckScreen({super.key});

  @override
  State<PointCheckScreen> createState() => _PointCheckScreenState();
}

class _PointCheckScreenState extends State<PointCheckScreen> {
  final invoiceCtrl = TextEditingController();
  final memberCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();
  final billCtrl = TextEditingController();

  bool loading = false;
  String? result;

  Future<void> submit() async {
    setState(() {
      loading = true;
      result = null;
    });

    final response = await ApiServiceFixed.checkOrAddPoints(
      invoiceNo: invoiceCtrl.text.trim(),
      memberId: memberCtrl.text.isEmpty ? null : memberCtrl.text.trim(),
      mobileNo: mobileCtrl.text.isEmpty ? null : mobileCtrl.text.trim(),
      billAmount: double.tryParse(billCtrl.text) ?? 0,
      deviceDateTime: DateTime.now(),
    );

    setState(() {
      loading = false;
      result = response['Message'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Point Check")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            _field(invoiceCtrl, "Invoice No"),
            _field(memberCtrl, "Member ID (optional)"),
            _field(mobileCtrl, "Mobile No (optional)"),
            _field(billCtrl, "Bill Amount", type: TextInputType.number),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: loading ? null : submit,
              child: loading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("CHECK / ADD POINTS"),
            ),

            if (result != null) ...[
              const SizedBox(height: 20),
              Text(
                result!,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController ctrl,
    String label, {
    TextInputType type = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: ctrl,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}
