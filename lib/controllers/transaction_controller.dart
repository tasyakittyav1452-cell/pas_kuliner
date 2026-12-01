import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/food_data.dart';
import '../models/food_model.dart';

class TransactionController extends GetxController {
  // Makanan yang diklik di halaman Home.
  final FoodModel foodDipilih = Get.arguments as FoodModel;

  // Semua menu makanan.
  final List<FoodModel> listFood = foodList;

  // Satu kolom jumlah untuk setiap menu.
  final List<TextEditingController> jumlahControllers = [];

  @override
  void onInit() {
    super.onInit();
    for (int i = 0; i < listFood.length; i++) {
      // Makanan yang diklik dimulai dari 1, yang lain 0.
      String awal = listFood[i].name == foodDipilih.name ? '1' : '0';
      jumlahControllers.add(TextEditingController(text: awal));
    }
  }

  // Dijalankan saat tombol Bayar ditekan.
  void bayar() {
    int subtotal = 0;
    List<Widget> daftarPesanan = [];

    // Menghitung subtotal dari semua menu yang jumlahnya lebih dari 0.
    for (int i = 0; i < listFood.length; i++) {
      int jumlah = int.tryParse(jumlahControllers[i].text) ?? 0;

      if (jumlah > 0) {
        int harga = listFood[i].price * jumlah;
        subtotal = subtotal + harga;
        daftarPesanan.add(baris('${listFood[i].name} x$jumlah', 'Rp$harga'));
      }
    }

    // Tidak ada menu yang dipilih.
    if (subtotal == 0) {
      Get.snackbar("error", "pilih minimal satu menu");
      return;
    }

    // Menentukan persen diskon berdasarkan subtotal.
    int persenDiskon;
    if (subtotal < 500000) {
      persenDiskon = 3;
    } else if (subtotal <= 1000000) {
      persenDiskon = 4;
    } else {
      persenDiskon = 5;
    }

    // Subtotal = jumlah semua harga x jumlah beli.
    // Diskon dan PPN dihitung dari subtotal.
    // Total Bayar = Subtotal + PPN - Diskon.
    int diskon = subtotal * persenDiskon ~/ 100;
    int ppn = subtotal * 5 ~/ 100;
    int total = subtotal + ppn - diskon;

    Get.dialog(
      AlertDialog(
        title: const Text('Rincian Pembayaran'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ...daftarPesanan,
              const Divider(),
              baris('Subtotal', 'Rp$subtotal'),
              baris('PPN (5%)', 'Rp$ppn'),
              baris('Diskon ($persenDiskon%)', '-Rp$diskon'),
              const Divider(),
              baris('Total Bayar', 'Rp$total', tebal: true),
            ],
          ),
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

  // Membuat satu baris rincian.
  Widget baris(String judul, String nilai, {bool tebal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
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
    for (int i = 0; i < jumlahControllers.length; i++) {
      jumlahControllers[i].dispose();
    }
    super.onClose();
  }
}