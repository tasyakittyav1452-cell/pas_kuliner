import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/transaction_controller.dart';

class TransactionPage extends StatelessWidget {
  const TransactionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TransactionController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaksi Makanan'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar makanan.
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                controller.food.image,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.restaurant, size: 80, color: Colors.orange),
              ),
            ),
            const SizedBox(height: 15),

            // Nama dan harga.
            Text(
              controller.food.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              'Harga: Rp${controller.food.price}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),

            // Deskripsi.
            Text(
              controller.food.description,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 25),

            // Input jumlah.
            const Text(
              'Jumlah Pesanan',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: controller.quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Masukkan jumlah pesanan',
              ),
            ),
            const SizedBox(height: 30),

            // Tombol Bayar.
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  controller.bayar();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Bayar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}