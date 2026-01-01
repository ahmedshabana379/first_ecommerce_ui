import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: Icon(Icons.arrow_back_ios, color: Color(0xffFF5E00),),
        title: Text(
          "Profile",
          style: TextStyle(
            color: Color(0xffFF5E00),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Image.asset("assets/images/Account (1).png",width: 300,),
            SizedBox(height: 30,),
            Image.asset("assets/images/App Setttings.png",width: 300)
          ],
        ),
      ),
      
    );
  }
}
