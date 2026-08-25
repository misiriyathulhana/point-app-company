import 'package:flutter/material.dart';
import 'package:voucher_company/models/voucher_model.dart';
import 'package:voucher_company/screens/api_service_fixed.dart';

class VoucherListScreen extends StatefulWidget {
    const VoucherListScreen({super.key});

  @override
  State<VoucherListScreen> createState() => _VoucherListScreenState();
}

class _VoucherListScreenState extends State<VoucherListScreen> {
  final TextEditingController memberCtrl = TextEditingController();
  List<VoucherModel> vouchers = [];
  bool loading = false;

  Future<void> loadVouchers() async {
  final id = memberCtrl.text.trim();

  if (id.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Please enter Member ID")),
    );
    return;
  }

  setState(() => loading = true);
  vouchers = await ApiServiceFixed.getVoucherList(id);
  setState(() => loading = false);
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Voucher List")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// SEARCH MEMBER
            TextField(
              controller: memberCtrl,
              decoration: InputDecoration(
                hintText: "Enter Member ID",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: loadVouchers,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            if (loading) const CircularProgressIndicator(),

            Expanded(
              child: ListView.builder(
                itemCount: vouchers.length,
                itemBuilder: (context, index) {
                  final v = vouchers[index];
                  final isNew = v.status == "New";

                  return Card(
                    color: isNew
                        ? Colors.green.withOpacity(0.1)
                        : Colors.grey.withOpacity(0.1),
                    child: ListTile(
                      title: Text(
                        "Voucher ₹${v.voucherValue}",
                        style: TextStyle(
                          color: isNew ? Colors.green : Colors.grey,
                        ),
                      ),
                      subtitle: Text(
                        "Voucher ID: ${v.voucherId}\n"
                        "Member: ${v.memberName}\n"
                        "Created: ${v.createdDate}\n"
                        "Redeemed: ${v.redeemedDate ?? '-'}",
                      ),
                      trailing: Text(v.status),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
