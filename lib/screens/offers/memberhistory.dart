import 'package:flutter/material.dart';
import 'package:voucher_company/models/member_model.dart';
import 'package:voucher_company/models/points_history_model.dart';
import 'package:voucher_company/screens/api_service_fixed.dart';

class MembersHistoryScreen extends StatefulWidget {
  const MembersHistoryScreen({super.key});

  @override
  State<MembersHistoryScreen> createState() => _MembersHistoryScreenState();
}

class _MembersHistoryScreenState extends State<MembersHistoryScreen> {
  final TextEditingController searchController = TextEditingController();

  MemberModel? member;
  List<PointsHistoryModel> history = [];
  bool loading = false;

  Future<void> searchMember() async {
    setState(() => loading = true);

    member = await ApiServiceFixed.getMember(searchController.text);
    history = await ApiServiceFixed.getPointsHistory(searchController.text);

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Members History")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// 🔍 Search
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Enter Member ID / Mobile",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: searchMember,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            if (loading) const CircularProgressIndicator(),

            /// 👤 Member Info
            if (member != null)
              Card(
                child: ListTile(
                  title: Text(member!.memberName),
                  subtitle: Text(
                    "RegNo: ${member!.regNo}\n"
                    "Mobile: ${member!.mobileNo1}\n"
                    "Card: ${member!.cardType}",
                  ),
                ),
              ),

            const SizedBox(height: 12),

            /// 📜 History List
            Expanded(
              child: ListView.builder(
                itemCount: history.length,
                itemBuilder: (context, index) {
                  final item = history[index];
                  final isEarn = item.type == "Earn";

                  return Card(
                    color: isEarn
                        ? Colors.green.withOpacity(0.1)
                        : Colors.red.withOpacity(0.1),
                    child: ListTile(
                      title: Text(
                        "${item.type} • ${item.points} pts",
                        style: TextStyle(
                          color: isEarn ? Colors.green : Colors.red,
                        ),
                      ),
                      subtitle: Text(
                        "Invoice: ${item.invoiceNo}\n"
                        "Amount: ${item.amount}\n"
                        "Value: ${item.moneyValue}\n"
                        "Date: ${item.date}",
                      ),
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
