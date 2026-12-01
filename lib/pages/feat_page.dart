import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/team_controller.dart';

class FeatPage extends StatelessWidget {
  const FeatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TeamController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('English Premier League'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Obx(
            () => controller.isloading.value
        // Loading selama data diambil.
            ? const Center(
          child: CircularProgressIndicator(color: Colors.orange),
        )
            : ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.listTeams.length,
          itemBuilder: (context, index) {
            final team = controller.listTeams[index];

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: Image.network(
                  team.strBadge,
                  width: 50,
                  height: 50,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.sports_soccer, size: 40),
                ),
                title: Text(
                  team.strTeam,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('Stadion: ${team.strStadium}'),
              ),
            );
          },
        ),
      ),
    );
  }
}