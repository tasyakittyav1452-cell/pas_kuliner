import '../models/team_model.dart';
import '../services/api_service.dart';

class TeamController {
  final ApiService apiService = ApiService();

  Future<List<Team>> getTeams() async {
    final result = await apiService.getTeams();
    return result.teams;
  }
}