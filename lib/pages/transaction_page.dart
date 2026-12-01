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
      body: Column(
        children: [
          // Daftar semua menu, masing-masing punya kolom jumlah.
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: controller.listFood.length,
              itemBuilder: (context, index) {
                final food = controller.listFood[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        food.image,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.restaurant,
                            size: 40, color: Colors.orange),
                      ),
                    ),
                    title: Text(
                      food.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('Rp${food.price}\n${food.description}'),
                    isThreeLine: true,

                    // Kolom jumlah beli untuk menu ini.
                    trailing: SizedBox(
                      width: 60,
                      child: TextField(
                        controller: controller.jumlahControllers[index],
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Qty',
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Info aturan diskon dan tombol Bayar.
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(
              children: [
                const Text(
                  'Diskon: di bawah Rp500.000 = 3%, Rp500.000 - Rp1.000.000 = 4%, di atas Rp1.000.000 = 5%',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 10),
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
        ],
      ),
    );
  }
}