import 'package:flutter/material.dart';
import 'package:store_app/features/screens/welcome-screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3)).then((value) {
      if(mounted)
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>WelcomeScreen()), );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset("assets/images/—Pngtree—cart trolley logo letter ls_5444488 1.png",width: 320,)
        ],
      ),
    );
  }
}
