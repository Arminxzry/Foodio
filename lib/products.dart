enum Category { fastFood, drinks, snacks }

extension CategoryExt on Category {
  String get name {
    switch (this) {
      case Category.fastFood:
        return 'Fast Food';
      case Category.drinks:
        return 'Drinks';
      case Category.snacks:
        return 'Snacks';
    }
  }
}

class Product {
  final String id;
  final String title;
  final String description;
  final double price;
  final String image; // asset path or network URL
  final Category category;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
    required this.category,
  });
}

/// Simple container for product lists and helpers used by the app.
class ProductsList {
  static final List<Product> products = [
    // F A S T F O O D S
    Product(
      id: 'ff1',
      title: 'Cheeseburger',
      description: 'Juicy beef patty with cheese, lettuce and tomato.',
      price: 5.99,
      image: 'images/products/fastfood1.png',
      category: Category.fastFood,
    ),
    Product(
      id: 'ff2',
      title: 'Fries',
      description: 'Crispy golden fries.',
      price: 2.49,
      image: 'images/products/fastfood2.png',
      category: Category.fastFood,
    ),
    Product(
      id: 'ff3',
      title: 'Fried Chicken',
      description: 'Crispy fried chicken pieces.',
      price: 6.49,
      image: 'images/products/fastfood3.png',
      category: Category.fastFood,
    ),
    Product(
      id: 'ff4',
      title: 'Fried Chicken',
      description: 'Crispy fried chicken pieces.',
      price: 6.49,
      image: 'images/products/fastfood4.png',
      category: Category.fastFood,
    ),
    Product(
      id: 'ff5',
      title: 'Fried Chicken',
      description: 'Crispy fried chicken pieces.',
      price: 6.49,
      image: 'images/products/fastfood5.png',
      category: Category.fastFood,
    ),
    Product(
      id: 'ff6',
      title: 'Fried Chicken',
      description: 'Crispy fried chicken pieces.',
      price: 6.49,
      image: 'images/products/fastfood6.png',
      category: Category.fastFood,
    ),
    Product(
      id: 'ff7',
      title: 'Fried Chicken',
      description: 'Crispy fried chicken pieces.',
      price: 6.49,
      image: 'images/products/fastfood7.png',
      category: Category.fastFood,
    ),
    Product(
      id: 'ff8',
      title: 'Fried Chicken',
      description: 'Crispy fried chicken pieces.',
      price: 6.49,
      image: 'images/products/fastfood8.png',
      category: Category.fastFood,
    ),
    Product(
      id: 'ff9',
      title: 'Fried Chicken',
      description: 'Crispy fried chicken pieces.',
      price: 6.49,
      image: 'images/products/fastfood9.png',
      category: Category.fastFood,
    ),
    Product(
      id: 'ff10',
      title: 'Fried Chicken',
      description: 'Crispy fried chicken pieces.',
      price: 6.49,
      image: 'images/products/fastfood10.png',
      category: Category.fastFood,
    ),
    // D R I N K S
    Product(
      id: 'd1',
      title: 'Coca-Cola',
      description: 'Refreshing cola drink.',
      price: 1.99,
      image: 'images/products/drink1.png',
      category: Category.drinks,
    ),
    Product(
      id: 'd2',
      title: 'Orange Juice',
      description: 'Freshly squeezed orange juice.',
      price: 2.99,
      image: 'images/products/drink2.png',
      category: Category.drinks,
    ),
    Product(
      id: 'd3',
      title: 'Orange Juice',
      description: 'Freshly squeezed orange juice.',
      price: 2.99,
      image: 'images/products/drink3.png',
      category: Category.drinks,
    ),
    Product(
      id: 'd4',
      title: 'Orange Juice',
      description: 'Freshly squeezed orange juice.',
      price: 2.99,
      image: 'images/products/drink4.png',
      category: Category.drinks,
    ),
    Product(
      id: 'd5',
      title: 'Orange Juice',
      description: 'Freshly squeezed orange juice.',
      price: 2.99,
      image: 'images/products/drink5.png',
      category: Category.drinks,
    ),
    // S N A C K S
    Product(
      id: 's1',
      title: 'Chocolate Bar',
      description: 'Milk chocolate bar.',
      price: 1.49,
      image: 'images/products/snack1.png',
      category: Category.snacks,
    ),
    Product(
      id: 's2',
      title: 'Potato Chips',
      description: 'Salted potato chips.',
      price: 1.29,
      image: 'images/products/snack2.png',
      category: Category.snacks,
    ),
    Product(
      id: 's3',
      title: 'Potato Chips',
      description: 'Salted potato chips.',
      price: 1.29,
      image: 'images/products/snack3.png',
      category: Category.snacks,
    ),
  ];

  static List<Product> getByCategory(Category c) =>
      products.where((p) => p.category == c).toList();
}

class CartItems {
  static final List<Product> cartItems = [
    // Product(
    //   id: 'ff1',
    //   title: 'Cheeseburger',
    //   description: 'Juicy beef patty with cheese, lettuce and tomato.',
    //   price: 5.99,
    //   image: 'images/products/fastfood1.png',
    //   category: Category.fastFood,
    // ),
    // Product(
    //   id: 's3',
    //   title: 'Potato Chips',
    //   description: 'Salted potato chips.',
    //   price: 1.29,
    //   image: 'images/products/snack3.png',
    //   category: Category.snacks,
    // ),
    // Product(
    //   id: 'd5',
    //   title: 'Orange Juice',
    //   description: 'Freshly squeezed orange juice.',
    //   price: 2.99,
    //   image: 'images/products/drink5.png',
    //   category: Category.drinks,
    // ),
  ];
}
