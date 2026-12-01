import 'package:get/get.dart';
import '../models/team_model.dart';
import '../services/api_service.dart';

class TeamController extends GetxController {
  final ApiService apiService = ApiService();

  // Daftar tim yang dipantau oleh Obx.
  final RxList<Team> listTeams = <Team>[].obs;

  // true = sedang loading.
  var isloading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getTeams();
  }

  void getTeams() async {
    try {
      isloading.value = true;
      final result = await apiService.getTeams();
      listTeams.value = result.teams;
    } catch (e) {
      Get.snackbar("gagal", e.toString());
    }
    isloading.value = false;
  }
}