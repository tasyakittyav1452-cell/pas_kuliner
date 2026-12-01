import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/food_model.dart';

class TransactionController extends GetxController {
  // Data makanan yang dikirim dari halaman Home.
  final FoodModel food = Get.arguments as FoodModel;

  final TextEditingController quantityController =
  TextEditingController(text: '1');

  // Dijalankan saat tombol Bayar ditekan.
  void bayar() {
    int jumlah = int.tryParse(quantityController.text) ?? 1;
    if (jumlah < 1) {
      jumlah = 1;
    }

    int subtotal = food.price * jumlah;
    int ppn = (subtotal * 0.05).round();
    int total = subtotal + ppn;

    Get.dialog(
      AlertDialog(
        title: const Text('Rincian Pembayaran'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            baris('Subtotal', 'Rp$subtotal'),
            baris('PPN (5%)', 'Rp$ppn'),
            const Divider(),
            baris('Total Bayar', 'Rp$total', tebal: true),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  // Membuat satu baris rincian pembayaran.
  Widget baris(String judul, String nilai, {bool tebal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(judul,
              style: TextStyle(
                  fontWeight: tebal ? FontWeight.bold : FontWeight.normal)),
          Text(nilai,
              style: TextStyle(
                  fontWeight: tebal ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }

  @override
  void onClose() {
    quantityController.dispose();
    super.onClose();
  }
}