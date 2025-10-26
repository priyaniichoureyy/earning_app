import 'package:flutter/material.dart';

class RewardingLevelsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Rewarding Levels"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Your Levels",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            /// **Level Card 1**
            LevelCard(
              name: "Anmol Pandya",
              level: "Level 5",
              progress: 0.8,
            ),

            /// **Level Card 2**
            LevelCard(
              name: "Priyani Chourey",
              level: "Level 3",
              progress: 0.5,
            ),

            /// **More Levels Placeholder**
            Expanded(
              child: Center(
                child: Text(
                  "More levels coming soon...",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 📌 **Reusable Widget for Level Card**
class LevelCard extends StatelessWidget {
  final String name;
  final String level;
  final double progress;

  LevelCard({required this.name, required this.level, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(level, style: TextStyle(fontSize: 16, color: Colors.grey[700])),
                SizedBox(height: 8),
                SizedBox(
                  width: 200,
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey[300],
                    color: Colors.orange,
                    minHeight: 8,
                  ),
                ),
              ],
            ),
            Icon(Icons.star, color: Colors.orange, size: 32),
          ],
        ),
      ),
    );
  }
}
