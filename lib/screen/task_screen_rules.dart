import 'package:flutter/material.dart';

class TaskRulesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Read News"), backgroundColor: Colors.orange),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/news.png", width: 100, height: 100),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text("Rules of Task", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text("🔸 Keep scrolling for 10 minutes.\n🔸 Click every 30 seconds.\n🔸 Don't stay still for more than 30 sec."),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                  onPressed: () {
                    Navigator.pushNamed(context, '/webViewTask');
                  },
                  child: Text("Start Task"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
