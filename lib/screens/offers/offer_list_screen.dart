import 'package:flutter/material.dart';
import 'package:voucher_company/models/offer_model.dart';
import 'package:voucher_company/screens/api_service_fixed.dart';
import 'package:voucher_company/screens/offers/add_offer_screen.dart';




class OfferListScreen extends StatefulWidget {
  const OfferListScreen({super.key});

  @override
  State<OfferListScreen> createState() => _OfferListScreenState();
}

class _OfferListScreenState extends State<OfferListScreen> {
  late Future<List<OfferModel>> offersFuture;

  @override
  void initState() {
    
    super.initState();
    
    _loadOffers();
  }

  void _loadOffers() {
    offersFuture = ApiServiceFixed.getOffers();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Today's Offers"),

        /// ✅ ADD BUTTON — ALWAYS VISIBLE ON POS
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: "Add Offer",
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddOfferScreen(),
                ),
              );

              setState(() {
                _loadOffers();
              });
            },
          ),
        ],
      ),

      body: FutureBuilder<List<OfferModel>>(
        future: offersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("No offers available today"),
            );
          }

          final offers = snapshot.data!;

          return ListView.builder(
            itemCount: offers.length,
            itemBuilder: (context, index) {
              final offer = offers[index];

              return Card(
                margin: const EdgeInsets.all(10),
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

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(offer.offerDesc),
                      const SizedBox(height: 4),
                      Text(
                        "Valid till: ${offer.endDate.toLocal().toString().split(' ')[0]}",
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),

                  trailing: IconButton(
  icon: const Icon(Icons.delete, color: Colors.red),
  onPressed: () async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Offer"),
        content: const Text("Are you sure you want to delete this offer?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              "Delete",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final success =
          await ApiServiceFixed.deleteOffer(offer.offerId);

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Offer deleted successfully")),
        );

        setState(() {
          _loadOffers(); // refresh list
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to delete offer")),
        );
      }
    }
  },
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
