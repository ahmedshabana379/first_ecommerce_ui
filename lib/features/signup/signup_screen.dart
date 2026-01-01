import 'package:flutter/material.dart';
import 'package:store_app/features/widgets/app_field/app_field.dart';
import 'package:store_app/features/login/signin_screen.dart';

import '../../home_nav/view.dart';
import '../widgets/custom_password/custom_password_field.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        elevation: 0,
        leading: IconButton( color: Color(0xffFF5E00), onPressed: () {
          Navigator.pop(context);
        }, icon:Icon(Icons.arrow_back_ios,) ),
        title: Text("Sign Up", style: TextStyle(color: Color(0xffFF5E00))),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 20),
              Center(
                child: Image.asset("assets/images/Group 7086.png", width: 270),
              ),
              SizedBox(height: 30),
              Text(
                "Please enter your information to \ncreate an account",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Color(0xff6D3805),
                ),
              ),
              SizedBox(height: 20),
              AppField(hintText: "Name"),
              SizedBox(height: 16),

              AppField(hintText: "Email"),
              SizedBox(height: 16),
              CustomPasswordField(hintText: "Password"),

              SizedBox(height: 16),
              CustomPasswordField(hintText: "Confirm Password"),

              SizedBox(height: 25),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HomeNav(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xffFF5E00),
                ),
                child: Text(
                  "Sign up",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    " have an account? ",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Color(0xff6D3805),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SignInScreen(),
                        ),
                      );
                    },
                    child: Text(
                      "Sign In",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        color: Color(0xffFF5E00),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
