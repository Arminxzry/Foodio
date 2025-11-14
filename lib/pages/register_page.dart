import 'package:flutter/material.dart';
import 'package:foodio/components/mytextfield.dart';
import 'package:foodio/components/redlargebutton.dart';
import 'package:foodio/components/rhombus_container.dart';
import 'package:foodio/components/terms_of_use_widget.dart';
import 'package:foodio/constants.dart';
import 'package:foodio/pages/main_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool isChecked = true;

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
          Text('Register', style: largetext),
          Text('Create your new account.', style: mediumtext),
          SizedBox(height: 60),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: MyTextField(hinttext: "Full Name"),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: MyTextField(hinttext: "Email or Phone"),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: MyTextField(hinttext: "Password"),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: MyTextField(hinttext: "Confrim Password"),
          ),
          Row(
            children: [
              Checkbox(
                checkColor: Colors.white,
                activeColor: redColor,
                hoverColor: redColor,
                overlayColor: WidgetStateProperty.all(Colors.white),
                value: isChecked,
                onChanged: (bool? value) {
                  setState(() {
                    isChecked = value!;
                  });
                },
              ),
              //Put a link to the Terms and Privacy page
              TermsOfUse(),
            ],
          ),
          SizedBox(height: 40),
          RedLargebutton(
            setWidth: 142,
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => MainPage())),
            child: Text('Register', style: buttontext),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Have an account?',
                style: mediumtext?.copyWith(color: Colors.grey),
              ),
              SizedBox(width: 3),
              Text('Login', style: largetext?.copyWith(fontSize: 18)),
            ],
          ),
        ],
      ),
    );
  }
}
