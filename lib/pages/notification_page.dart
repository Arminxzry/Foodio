import 'package:flutter/material.dart';
import 'package:foodio/components/notifCard.dart';
import 'package:foodio/constants.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 30),
                child: Text('New', style: notifBold!.copyWith(fontSize: 20)),
              ),
              SizedBox(height: 20),
              NotificationCard(
                children: [
                  Text('Welcome to Fodio', style: notifBold),
                  Text('Order your Favorite Food Quick', style: notifMedium),
                ],
                
              ),
              NotificationCard(
                children: [
                  Text('How to Order?', style: notifBold),
                  Text('Just click on your favorite food and add it to cart', style: notifMedium),
                ],
                
              ),
              NotificationCard(
                children: [
                  Text('Favorite Foods', style: notifBold),
                  Text('You can easily have a list of your favotite foods', style: notifMedium),
                ],
                
              ),
            ],
          ),
        ),
      ),
    );
  }
}
