import 'package:get/get.dart';
import 'pages/login_page.dart';
import 'pages/main_menu.dart';
import 'pages/transaction_page.dart';

class Routes {
  // Nama rute dijadikan konstanta supaya tidak salah ketik.
  static const String login = "/login";
  static const String mainMenu = "/mainmenu";
  static const String transaction = "/transaction";

  // Daftar halaman yang menghubungkan nama rute dengan halamannya.
  static final myPages = [
    GetPage(name: login, page: () => const LoginPage()),
    GetPage(name: mainMenu, page: () => const MainMenu()),
    GetPage(name: transaction, page: () => const TransactionPage()),
  ];
}