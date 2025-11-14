import 'package:flutter/material.dart';
import 'package:foodio/components/redlargebutton.dart';
import 'package:foodio/constants.dart';
import 'package:foodio/pages/login_page.dart';
import 'package:foodio/pages/register_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            'images/welcome_image.jpg',
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Image.asset('images/red_splash_logo_l.png', width: 300),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 30),
                child: Text('Welcome!', style: largetext),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: 10,
                  left: 40,
                  right: 40,
                  bottom: 40,
                ),
                child: Text(
                  'Order your favorite meals online — fast, fresh, and with great variety.',
                  style: mediumtext,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 80),
              //Login button
              RedLargebutton(
                child: Text('Login', style: buttontext),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage()));
                },
              ),
              SizedBox(height: 20),
              //Register button
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterPage()));
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(Colors.white),
                  padding: WidgetStateProperty.all(
                    EdgeInsets.symmetric(horizontal: 142, vertical: 15),
                  ),
                  shape: WidgetStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  side: WidgetStateProperty.all(BorderSide(color: redColor)),
                ),
                child: Text(
                  'Register',
                  style: buttontext?.copyWith(color: redColor),
                ),
              ),
              SizedBox(height: 40),
            ],
          ),
        ],
      ),
    );
  }
}

