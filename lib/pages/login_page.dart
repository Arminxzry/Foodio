import 'package:flutter/material.dart';
import 'package:foodio/components/mytextfield.dart';
import 'package:foodio/components/redlargebutton.dart';
import 'package:foodio/components/rhombus_container.dart';
import 'package:foodio/constants.dart';
import 'package:foodio/pages/main_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      floatingActionButton: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: RhombusContainer(
          color: Colors.white,
          child: Icon(Icons.arrow_back_ios_new_sharp, color: redColor),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startTop,
      backgroundColor: Color(0xfffcfcfc),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Welcome Back!', style: largetext),
          Text('Login to your account', style: mediumtext),
          SizedBox(height: 60),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: MyTextField(hinttext: "Email or Phone"),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: MyTextField(hinttext: "Password"),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 250),
            child: Text(
              'forgot password?',
              style: largetext?.copyWith(fontSize: 15),
            ),
          ),
          SizedBox(height: 40),
          RedLargebutton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => MainPage())),
            child: Text('Login', style: buttontext),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Don\'t have account?',
                style: mediumtext?.copyWith(color: Colors.grey),
              ),
              SizedBox(width: 3),
              Text('Register', style: largetext?.copyWith(fontSize: 18)),
            ],
          ),
        ],
      ),
    );
  }
}
