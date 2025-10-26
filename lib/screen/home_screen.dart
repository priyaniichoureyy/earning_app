import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Image.asset("assets/salary.png", width: 100, height: 100);


    return Scaffold(
      
      appBar: AppBar(title: Text("COINBOOST"), backgroundColor: Colors.orange, ),

      body: Column(
        children: [
          
          Image.asset("assets/home.png", width: 100, height: 100),


          ListTile(
            leading: Icon(Icons.article, color: Colors.orange),
            title: Text("Read News"),
            
            onTap: () {
              Navigator.pushNamed(context, '/taskRules');
            },
          ),
          ListTile(
            leading: Icon(Icons.star, color: Colors.orange),
            title: Text("Rewarding Levels"),
            onTap: () {
              Navigator.pushNamed(context, '/rewardingLevels');
            },
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.orange,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "Rewards"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
