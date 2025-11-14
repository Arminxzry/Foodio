import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foodio/components/rhombus_container.dart';
import 'package:foodio/constants.dart';
import 'package:foodio/products.dart';

class ProductPage extends StatefulWidget {
  final Product product;
  const ProductPage({super.key, required this.product});

  @override
  State<ProductPage> createState() => _ProductPageState();
  
}

class _ProductPageState extends State<ProductPage> {
  int productNumber = 1;
  bool isLiked = false;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Column(
            children: [
              // back button  &  like button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: RhombusContainer(
                      color: Colors.white,
                      child: Icon(
                        Icons.arrow_back_ios_new_sharp,
                        color: redColor,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isLiked = !isLiked;
                      });
                    },
                    child: RhombusContainer(
                      color: Colors.white,
                      child: Icon(
                        isLiked
                            ? CupertinoIcons.heart_fill
                            : CupertinoIcons.heart,
                        color: redColor,
                      ),
                    ),
                  ),
                ],
              ),
              // Product Image
              Image.asset(widget.product.image, height: 350, width: 350),

              // Product SetNumber Widget
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      if (productNumber > 1) {
                        setState(() {
                          productNumber--;
                        });
                      }
                    },
                    child: RhombusContainer(
                      width: 45,
                      height: 45,
                      color: redColor,
                      child: Icon(Icons.remove, color: Colors.white),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20),
                    child: Text(
                      productNumber.toString(),
                      style: productNumberStyle,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        productNumber++;
                      });
                    },
                    child: RhombusContainer(
                      width: 45,
                      height: 45,
                      color: redColor,
                      child: Icon(Icons.add, color: Colors.white),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 25, 8, 25),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey,
                          spreadRadius: 5,
                          blurRadius: 7,
                          offset: Offset(0, 3), // changes position of shadow
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                          child: Text(
                            widget.product.title,
                            style: foodNameText,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                          child: Text(
                            widget.product.description,
                            style: foodDescriptionText,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: Icon(
                                  CupertinoIcons.clock,
                                  size: 20,
                                  color: redColor,
                                ),
                              ),
                              Text(
                                '25 min',
                                style: foodDescriptionText!.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 100, 20, 0),
                          child: Text(
                            'Total Price:',
                            style: foodDescriptionText,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '\$${(widget.product.price * productNumber).toStringAsFixed(2)}',
                                style: foodPriceText,
                              ),
                              //cart add button
                              GestureDetector(
                                onTap: () {
                                  CartItems.cartItems.add(widget.product);
                                  Navigator.pop(context);
                                },
                                child: RhombusContainer(
                                  color: redColor,
                                  child: Icon(
                                    CupertinoIcons.cart_fill,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
