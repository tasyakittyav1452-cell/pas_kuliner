import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../pages/home_page.dart';
import '../pages/feat_page.dart';
import '../pages/profile_page.dart';

class MainMenuController extends GetxController {
  // Index menu yang sedang dipilih.
  final RxInt selectedIndex = 0.obs;

  // Daftar halaman: 0 = Home, 1 = Feat, 2 = Profile.
  List<Widget> listPages = [HomePage(), FeatPage(), ProfilePage()];

  void changePage(int index) {
    selectedIndex.value = index;
  }
}