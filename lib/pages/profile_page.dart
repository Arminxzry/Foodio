import 'package:flutter/material.dart';
import 'package:foodio/components/informationcardbutton.dart';
import 'package:foodio/components/redlargebutton.dart';
import 'package:foodio/constants.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('Profile', style: profileTitleStyle),
            // Profile picture and the Redline behind
            Stack(
              alignment: Alignment.center,
              children: [
                // Redline
                Transform.flip(
                  flipX: true,
                  child: ClipPath(
                    clipper: _DiagonalClipper(),
                    child: Container(
                      height: 150,
                      width: double.infinity,
                      color: redColor,
                    ),
                  ),
                ),
                // Profile Picture
                Padding(
                  padding: const EdgeInsets.only(top: 100),
                  child: Container(
                    padding: EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade300,
                          spreadRadius: 1,
                          blurRadius: 3,
                          offset: Offset(0, 5), // changes position of shadow
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 70,

                      backgroundImage: AssetImage('images/profile_picture.jpg'),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 25),
            // Information : Name, Email, Number
            Text('Jason Tod', style: profileTitleStyle),
            Text('jasontod@gmail.com', style: profileTextStyle),
            Text('+12345678900', style: profileTextStyle),
            // Edit Profile Button
            Padding(
              padding: const EdgeInsets.only(top: 10,bottom: 20),
              child: RedLargebutton(
                
                setWidth: 50,
                onPressed: () {},
                child: Text('Edit Profile', style: cartRedButtonText),
              ),
            ),
            // Information Buttons
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 70),
              child: InfoCard(info: 'Order history'),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: InfoCard(info: 'My Adresses'),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
              child: InfoCard(info: 'My Favorites'),
            ),
          ],
        ),
      ),
    );
  }
}



class _DiagonalClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    //0.1 rotated rectangle
    final path = Path();
    path.lineTo(0, size.height - 30);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 30);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}