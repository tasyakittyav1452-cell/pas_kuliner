import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/login_model.dart';
import '../routes.dart';

class LoginController extends GetxController {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // true = sedang loading.
  var isloading = false.obs;

  void login() async {
    // Cek input kosong.
    if (usernameController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar("error", "username dan password harus terisi");
      return;
    }

    try {
      isloading.value = true;

      final response = await http.post(
        Uri.parse("https://mediadwi.com/api/latihan/login"),
        body: {
          'username': usernameController.text,
          'password': passwordController.text,
        },
      );



      if (response.statusCode == 200) {
        final loginModel = loginModelFromJson(response.body);

        if (loginModel.status == true) {
          // Berhasil: pindah ke Main Menu, halaman login dihapus
          // sehingga tidak bisa kembali.
          Get.offAllNamed(Routes.mainMenu);
        } else {
          Get.snackbar("gagal", loginModel.message);
        }
      } else {
        Get.snackbar("gagal", "cek internet connection");
      }

      isloading.value = false;
    } catch (e) {
      isloading.value = false;
      Get.snackbar("gagal", e.toString());
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}