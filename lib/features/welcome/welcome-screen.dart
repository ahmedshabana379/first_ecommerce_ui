import 'package:flutter/material.dart';
import 'package:store_app/features/login/signin_screen.dart';
import 'package:store_app/features/signup/signup_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(23.0),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 50,),
            Padding(
              padding: const EdgeInsets.only(bottom: 23),
              child: Image.asset("assets/images/Illustration (1).png"),
            ),
            Center(
              child: Text(
                'Welcome to our app',
                style: TextStyle(
                  color: Color(0xff7F4E1D),
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 10,),
            Center(
              child: Text("     Shop online and get grocerie \ndelivered from stores to your home \n              in as fast as 1 hour .",style: TextStyle(

                color: Color(0xff7F4E1D),
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),),
            ),SizedBox(height: 30,),
             ElevatedButton(onPressed: (){
               Navigator.push(context, MaterialPageRoute(builder: (context)=>SignUpScreen()));
             },style: ElevatedButton.styleFrom(backgroundColor: Color(0xffFF5E00),), child: Text("Sign up",style: TextStyle(color: Colors.white,) ))
            ,
          SizedBox(height: 10,),ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>SignInScreen()));
            },style: ElevatedButton.styleFrom(backgroundColor: Colors.white,side: BorderSide(color: Color(0xffFF5E00))), child: Text("Sign in",style: TextStyle(color: Color(0xffFF5E00)),),)
          ],
        ),
      ),
    );
  }
}
