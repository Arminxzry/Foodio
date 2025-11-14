import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foodio/components/cartItemsCard.dart';
import 'package:foodio/constants.dart';
import 'package:foodio/products.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<Product> cartItems = CartItems.cartItems;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('Cart', style: cartTextStyle),
            
            // Cart items list
            SizedBox(
              width: double.infinity,
              height: 580,
              child: cartItems.isEmpty
                  ? Center(
                      child: Text(
                        'No products',
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: cartItems.length,
                      itemBuilder: (context, index) {
                        return CardItem(product: cartItems[index]);
                      },
                    ),
            ),
            // Final Information Container
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Container(
                  padding: EdgeInsets.fromLTRB(25, 25, 25, 0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade400,
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: Offset(0, 3), // changes position of shadow
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text('Delivery Time:', style: cartContainerTextStyle),
                          SizedBox(width: 130),
                          Icon(CupertinoIcons.clock, color: redColor, size: 20),
                          Text(' 25 min', style: cartTextStyle),
                        ],
                      ),
                      SizedBox(height: 20),
                      Align(
                        alignment: AlignmentGeometry.topLeft,
                        child: Text(
                          'Total Price:',
                          style: cartContainerTextStyle,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('\$10.27', style: cartContainerPriceStyle),
                          Container(
                            height: 40,
                            width: 130,
                            decoration: BoxDecoration(color: redColor, borderRadius: BorderRadius.circular(13)),
                            child: Center(child: Text('Place Order',style: cartRedButtonText,),),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
