import 'package:flutter/material.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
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
              SizedBox(height: 5),
              TextFormField(
                decoration: InputDecoration(
                  hintText: "Email",
                  hintStyle: TextStyle(color: Color(0xffAC8E71)),

                  filled: true,
                  fillColor: Color(0xffF3F3F3),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xffFF5E00)),
                  ),
                ),
              ),
              SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(
                  hintText: "Password",
                  hintStyle: TextStyle(color: Color(0xffAC8E71)),
                  suffixIcon: Icon(
                    Icons.remove_red_eye_outlined,
                    color: Color(0xffFF5E00),
                  ),
                  filled: true,
                  fillColor: Color(0xffF3F3F3),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xffFF5E00)),
                  ),
                ),
              ),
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
              SizedBox(height: 25,),
              ElevatedButton(onPressed: (){}, child: Text("Sign in",style: TextStyle(color: Colors.white,) ),style: ElevatedButton.styleFrom(backgroundColor: Color(0xffFF5E00))
              ),
              SizedBox(height: 10,),
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
  Text("Don't have an account? ", style: TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14,
    color: Color(0xff6D3805),
  ),
  ),
    Text("Sign Up", style: TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 15,
      color: Color(0xffFF5E00),
    ),)
],)
            ],
          ),
        ),
      ),
    );
  }
}
