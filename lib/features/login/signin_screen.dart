import 'package:flutter/material.dart';
import 'package:store_app/features/widgets/custom_password/custom_password_field.dart';
import 'package:store_app/features/signup/signup_screen.dart';

import '../../home_nav/view.dart';
import '../widgets/app_field/app_field.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton( color: Color(0xffFF5E00), onPressed: () {
          Navigator.pop(context);
        }, icon:Icon(Icons.arrow_back_ios,) ),
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text("Sign In", style: TextStyle(color: Color(0xffFF5E00))),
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
                "Enter your Email and \nPassowrd to access your account",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Color(0xff6D3805),
                ),
              ),
              SizedBox(height: 20),
              AppField(hintText: "Email"),
              SizedBox(height: 16),
              CustomPasswordField(hintText: "Password"),
              SizedBox(height: 16),
              Text(
                "Forget Password",
                style: TextStyle(
                  color: Color(0xffFF5E00),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.end,
              ),
              SizedBox(height: 25),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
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
                  "Sign in",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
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
                          builder: (context) => SignUpScreen(),
                        ),
                      );
                    },
                    child: Text(
                      "Sign Up",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        color: Color(0xffFF5E00),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

