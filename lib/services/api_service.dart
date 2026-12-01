import 'package:http/http.dart' as http;
import '../models/team_model.dart';

class ApiService {
  static const String teamUrl =
      'https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League';

  Future<PremierLeagueModel> getTeams() async {
    final response = await http.get(Uri.parse(teamUrl));
    if (response.statusCode == 200) {
      return premierLeagueModelFromJson(response.body);
    }
    throw Exception('Gagal mengambil data tim');
  }
}