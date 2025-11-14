import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foodio/constants.dart';
import 'package:foodio/products.dart';

class CardItem extends StatelessWidget {
  final Product product;
  const CardItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20,10),
      child: Container(
        padding: EdgeInsets.only(top: 5, bottom: 5 ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              product.image,
              width: 140,
              height: 140,
              
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: cartTextStyle,
                  ),
                  SizedBox(height: 5),
                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: cartPriceStyle,
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Text('1x',style: cartPriceStyle!.copyWith(fontSize: 18),),
                IconButton(
                  icon: Icon(CupertinoIcons.delete_solid),
                  onPressed: () {
                    // Handle item removal from cart
                    CartItems.cartItems.remove(product);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}