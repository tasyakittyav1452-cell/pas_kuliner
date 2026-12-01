
import '../models/food_model.dart';

// Menyimpan daftar makanan yang tersedia.
final List<FoodModel> foodList = [
  const FoodModel(
    name: 'Nasi Goreng Spesial',
    price: 25000,
    image: 'assets/images/nasi_goreng.jpg',
    description: 'Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk.',
  ),
  const FoodModel(
    name: 'Ayam Bakar Madu',
    price: 30000,
    image: 'assets/images/ayam_bakar.jpg',
    description: 'Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.',
  ),
  const FoodModel(
    name: 'Sate Ayam Madura',
    price: 28000,
    image: 'assets/images/sate_ayam.jpg',
    description: '10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.',
  ),
  const FoodModel(
    name: 'Mie Ayam Bakso',
    price: 20000,
    image: 'assets/images/mie_ayam.jpg',
    description: 'Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.',
  ),
  const FoodModel(
    name: 'Es Teh Manis Jumbo',
    price: 8000,
    image: 'assets/images/es_teh_jumbo.jpg',
    description: 'Minuman teh melati segar dengan gula asli dan es batu kristal.',
  ),
];
