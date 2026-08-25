import 'package:flutter/material.dart';
import 'package:voucher_company/models/offer_model.dart';
import 'package:voucher_company/screens/api_service_fixed.dart';

import 'package:voucher_company/screens/offers/add_offer_screen.dart';


class OfferHomeScreen extends StatefulWidget {
  const OfferHomeScreen({super.key});

  @override
  State<OfferHomeScreen> createState() => _OfferHomeScreenState();
}

class _OfferHomeScreenState extends State<OfferHomeScreen> {
  late Future<List<OfferModel>> offersFuture;

  @override
  void initState() {
    super.initState();
    offersFuture = ApiServiceFixed.getOffers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("TODAY ACTIVE OFFERS"),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddOfferScreen(),
            ),
          );

          // 🔄 Refresh after add
          setState(() {
            offersFuture = ApiServiceFixed.getOffers(); // ✅ FIXED
          });
        },
        child: const Icon(Icons.add),
      ),

      body: FutureBuilder<List<OfferModel>>(
        future: offersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No offers available today"));
          }

          final offers = snapshot.data!;

          return ListView.builder(
            itemCount: offers.length,
            itemBuilder: (context, index) {
              final offer = offers[index];

              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                child: ListTile(
                  leading: offer.offerImage != null
                      ? Image.network(
                          offer.offerImage!,
                          width: 55,
                          fit: BoxFit.cover,
                        )
                      : const Icon(Icons.local_offer, size: 40),

                  title: Text(
                    offer.offerName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(offer.offerDesc),

                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.check_circle, color: Colors.green),
                      Text(
                        "Active",
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
