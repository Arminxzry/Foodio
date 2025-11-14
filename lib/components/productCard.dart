import 'package:flutter/material.dart';
import 'package:foodio/constants.dart';
import 'package:foodio/products.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    //food card
    return Container(
      height: 350,
      width: 230,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.5),
            spreadRadius: 3,
            blurRadius: 5,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //Image
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                image: DecorationImage(
                  image: AssetImage(product.image),
                ),
              ),
            ),
          ),

          //Food Name
          Text(product.title, style: foodNameText),
          SizedBox(height: 5),
          //Food Description
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              product.description,
              style: foodDescriptionText,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          //Price and Add to Cart button
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Text(
              "${product.price.toStringAsFixed(2)} \$",
              style: foodPriceText,
            ),
          ),
        ],
      ),
    );
  }
}



//images/products/fastfood1.png