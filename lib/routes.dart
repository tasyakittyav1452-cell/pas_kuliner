import 'package:get/get.dart';
import 'pages/login_page.dart';
import 'pages/main_menu.dart';

class Routes {
  // Nama rute dijadikan konstanta supaya tidak salah ketik.
  static const String login = "/login";
  static const String mainMenu = "/mainmenu";

  // Daftar halaman yang menghubungkan nama rute dengan halamannya.
  static final myPages = [
    GetPage(name: login, page: () => const LoginPage()),
    GetPage(name: mainMenu, page: () => const MainMenu()),
  ];
}