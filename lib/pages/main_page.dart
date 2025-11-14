import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foodio/components/mytextfield.dart';
import 'package:foodio/components/productCard.dart';
import 'package:foodio/components/rhombus_container.dart';
import 'package:foodio/constants.dart';
import 'package:foodio/pages/cart_page.dart';
import 'package:foodio/pages/notification_page.dart';
import 'package:foodio/pages/product_page.dart';
import 'package:foodio/pages/profile_page.dart';
import 'package:foodio/products.dart';
import 'package:google_fonts/google_fonts.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;
  final List _pages = [
    HomePage(),
    CartPage(),
    NotificationPage(),
    ProfilePage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar:
          //Bottom Navigation Bar
          BottomNavigationBar(

            onTap: (value) {
              setState(() {
                _selectedIndex = value;
              });
            },
            selectedLabelStyle: GoogleFonts.poppins(color: redColor),
            unselectedLabelStyle: GoogleFonts.poppins(color: greyColor),
            type: BottomNavigationBarType.shifting,
            currentIndex: _selectedIndex,
            backgroundColor: Colors.white,
            selectedItemColor: redColor,
            unselectedItemColor: greyColor,
            items: [
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.house_fill),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.cart_fill),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.bell_fill),
                label: 'Notifications',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.person_fill),
                label: 'Profile',
              ),
            ],
          ),
      body: _pages[_selectedIndex],
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> items = ["Fast Foods", "Drinks", "Snacks"];
  List<String> icons = [
    "images/FastFoods.png",
    "images/Drinks.png",
    "images/Snacks.png",
  ];

  int current = 0;
  Category currentcategory = ProductsList.products[0].category;
  @override
  Widget build(BuildContext context) {
    final selectedCategory = Category.values[current];
    final visibleProducts = ProductsList.getByCategory(selectedCategory);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(right: 20, left: 20),
        child: Column(
          children: [
            //AppDrawer & Profile icon
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RhombusContainer(
                  color: Colors.white,
                  child: Icon(Icons.menu, color: Colors.black),
                ),
                RhombusContainer(
                  color: Colors.white,
                  child: Icon(Icons.person, color: Colors.black),
                ), //add photo,
              ],
            ),

            SizedBox(height: 70),
            //Title text
            Row(
              children: [
                RichText(
                  text: TextSpan(
                    text: "Find your\n",
                    style: titletext,
                    children: [
                      TextSpan(
                        text: "Favorite Food ",
                        style: titletext?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: "here", style: titletext),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),
            //Search Bar
            Row(
              children: [
                Expanded(
                  child: MyTextField(
                    hinttext: "Search food",
                    prefixIcon: Icons.search,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 2),
                  child: RhombusContainer(
                    color: redColor,
                    width: 50,
                    height: 50,
                    child: Icon(
                      Icons.format_list_bulleted_sharp,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            //Filter Tabbar
            SizedBox(
              width: double.infinity,
              height: 80,
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: items.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            current = index;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.all(5),
                          width: 150,
                          height: 55,
                          decoration: BoxDecoration(
                            color: current == index
                                ? redColor
                                : Colors.blueGrey.shade50,
                            borderRadius: current == index
                                ? BorderRadius.circular(12)
                                : BorderRadius.circular(7),
                            border: current == index
                                ? Border.all(color: redColor, width: 2.5)
                                : null,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                icons[index],
                                width: 50,
                                height: 50,
                                color: current == index
                                    ? Colors.white
                                    : Colors.grey.shade400,
                              ),
                              Text(
                                items[index],
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  color: current == index
                                      ? Colors.white
                                      : Colors.grey.shade400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            //See all button
            // Align(
            //   alignment: Alignment.centerRight,
            //   child: TextButton(
            //     onPressed: () {
            //       print(current);
            //     },
            //     child: Text(
            //       "See all",
            //       style: TextStyle(color: redColor, fontSize: 17),
            //     ),
            //   ),
            // ),

            //Food or Product Card list
            SizedBox(
              width: double.infinity,
              height: 350,
              child: visibleProducts.isEmpty
                  ? Center(
                      child: Text(
                        'No products',
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: visibleProducts.length,
                      itemBuilder: (context, index) {
                        final p = visibleProducts[index];
                        return GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductPage(product: p),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ProductCard(product: p),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
