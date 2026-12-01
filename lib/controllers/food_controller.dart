import 'package:get/get.dart';
import '../data/food_data.dart';
import '../models/food_model.dart';

class FoodController extends GetxController {
  // Daftar makanan dari data lokal.
  final List<FoodModel> listFood = foodList;
}