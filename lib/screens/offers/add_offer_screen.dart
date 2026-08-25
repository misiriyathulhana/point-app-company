import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:voucher_company/screens/api_service_fixed.dart';

class AddOfferScreen extends StatefulWidget {
  const AddOfferScreen({super.key});

  @override
  State<AddOfferScreen> createState() => _AddOfferScreenState();
}

class _AddOfferScreenState extends State<AddOfferScreen> {
  DateTime? serverDate;
  final _formKey = GlobalKey<FormState>();

  final offerNameCtrl = TextEditingController();
  final offerDescCtrl = TextEditingController();
  final startDateCtrl = TextEditingController();
  final endDateCtrl = TextEditingController();
  final offerLinkCtrl = TextEditingController();

  DateTime? startDate;
  DateTime? endDate;

  File? image;
  bool loading = false;

  final ImagePicker picker = ImagePicker();
  void showImageSourceSheet() {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          leading: const Icon(Icons.camera_alt),
          title: const Text("Camera"),
          onTap: () {
            Navigator.pop(context);
            pickFromCamera();
          },
        ),
        ListTile(
          leading: const Icon(Icons.photo_library),
          title: const Text("Gallery"),
          onTap: () {
            Navigator.pop(context);
            pickFromGallery();
          },
        ),
      ],
    ),
  );
}
Future<void> getServerTime() async {
  try {
    final response =
        await http.get(Uri.parse("https://worldtimeapi.org/api/ip"));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      serverDate = DateTime.parse(data["datetime"]);
      setState(() {});
    }
  } catch (e) {
    print("Server time error");
  }
}
@override
void initState() {
  super.initState();
  getServerTime();
}
Future<void> pickFromCamera() async {
  final XFile? img =
      await picker.pickImage(source: ImageSource.camera);

  if (img != null) {
    setState(() => image = File(img.path));
  }
}

Future<void> pickFromGallery() async {
  final XFile? img =
      await picker.pickImage(source: ImageSource.gallery);

  if (img != null) {
    setState(() => image = File(img.path));
  }
}



  // ================= IMAGE PICK =================
  Future<void> pickImage() async {
    final XFile? img =
        await picker.pickImage(source: ImageSource.camera);

    if (img != null) {
      setState(() {
        image = File(img.path);
      });
    }
  }

  // ================= DATE PICK =================
  Future<void> pickDate(bool isStart) async {

  DateTime baseDate = serverDate ?? DateTime.now();

  final DateTime? d = await showDatePicker(
    context: context,
    firstDate: baseDate,
    lastDate: DateTime(2100),
    initialDate: baseDate,
  );

  if (d != null) {
    setState(() {
      if (isStart) {
        startDate = d;
        startDateCtrl.text = d.toIso8601String().split('T')[0];
      } else {
        endDate = d;
        endDateCtrl.text = d.toIso8601String().split('T')[0];
      }
    });
  }
}

  // ================= SAVE OFFER =================
  Future<void> saveOffer() async {
    if (!_formKey.currentState!.validate()) return;

    if (image == null || startDate == null || endDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("All fields and image required")),
      );
      return;
    }

    setState(() => loading = true);

    final bool ok = await ApiServiceFixed.addOffer(
  offerName: offerNameCtrl.text.trim(),
  offerDesc: offerDescCtrl.text.trim(),
  offerLink: offerLinkCtrl.text.trim(),   // NEW
  startDate: startDate!,
  endDate: endDate!,
  imageFile: image!,
);

    setState(() => loading = false);

    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Offer Added Successfully")),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to add offer")),
      );
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Offer")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Offer Name
              TextFormField(
                controller: offerNameCtrl,
                decoration: const InputDecoration(labelText: "Offer Name"),
                validator: (v) => v!.isEmpty ? "Required" : null,
              ),

              const SizedBox(height: 10),

              // Offer Description
              TextFormField(
                controller: offerDescCtrl,
                decoration:
                    const InputDecoration(labelText: "Offer Description"),
              ),

              const SizedBox(height: 10),
              TextFormField(
  controller: offerLinkCtrl,
  decoration: const InputDecoration(
    labelText: "Offer URL (optional)",
    hintText: "https://example.com/product",
  ),
),

              // Start Date
              TextFormField(
                controller: startDateCtrl,
                readOnly: true,
                onTap: () => pickDate(true),
                decoration:
                    const InputDecoration(labelText: "Start Date"),
              ),

              const SizedBox(height: 10),

              // End Date
              TextFormField(
                controller: endDateCtrl,
                readOnly: true,
                onTap: () => pickDate(false),
                decoration:
                    const InputDecoration(labelText: "End Date"),
              ),

              const SizedBox(height: 15),

              // Image Picker
              GestureDetector(
                onTap: showImageSourceSheet,
                child: Container(
                  height: 140,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                  ),
                  child: image == null
                      ? const Center(child: Text("Tap to capture image"))
                      : Image.file(image!, fit: BoxFit.cover),
                ),
              ),

              const SizedBox(height: 20),

              // Save Button
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: loading ? null : saveOffer,
                  child: loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("SAVE OFFER"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
