import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/food_controller.dart';
import '../models/food_model.dart';
import '../routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FoodController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Kuliner'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: controller.listFood.length,
        itemBuilder: (context, index) {
          final FoodModel food = controller.listFood[index];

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
                  const Icon(Icons.restaurant, size: 40, color: Colors.orange),
                ),
              ),
              title: Text(
                food.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Rp${food.price}'),
              trailing: const Icon(Icons.arrow_forward_ios),

              // Kirim data makanan ke halaman transaksi lewat arguments.
              onTap: () {
                Get.toNamed(Routes.transaction, arguments: food);
              },
            ),
          );
        },
      ),
    );
  }
}