import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
        
          Text("Welcome to COINBOOST", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold , )),
          Image.asset("assets/salary.png", width: 100, height: 100),

          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/home');
            },
            child: Text("Continue"),
          ),
        ],
      ),
    );
  }
}
