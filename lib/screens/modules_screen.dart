import 'package:flutter/material.dart';
import 'package:voucher_company/screens/offers/offer_list_screen.dart';
import 'package:voucher_company/screens/offers/memberhistory.dart';
import 'package:voucher_company/screens/offers/voucher_list_screen.dart';
import 'package:voucher_company/screens/offers/point_check_screen.dart';




class ModulesScreen extends StatelessWidget {
  const ModulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("")),
      body: GridView.count(
        crossAxisCount: 2,
        childAspectRatio: 1.3,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [

          /// ADD OFFERS
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const OfferListScreen(),
                ),
              );
            },
            child: _moduleTile(
              color: Colors.orange,
              icon: Icons.local_offer,
              text: "ADD OFFERS",
            ),
          ),

          /// MEMBERS HISTORY
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const MembersHistoryScreen(),
                ),
              );
            },
            child: _moduleTile(
              color: Colors.blue,
              icon: Icons.people,
              text: "MEMBERS HISTORY",
            ),
          ),

          /// 🟣 VOUCHER LIST (NEW)
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => VoucherListScreen(),

                ),
              );
            },
            child: _moduleTile(
              color: Colors.purple,
              icon: Icons.card_giftcard,
              text: "VOUCHER LIST 👀",

            ),
          ),
          /// 🟢 POINT CHECK
GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const PointCheckScreen(),
      ),
    );
  },
  child: _moduleTile(
    color: Colors.green,
    icon: Icons.point_of_sale,
    text: "POINT CHECK",
  ),
),

        ],
      ),
    );
  }

  Widget _moduleTile({
    required Color color,
    required IconData icon,
    required String text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 12),
          Text(text, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
