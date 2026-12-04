
/*
             Map
1. what is map in dart
A map stores information as key-value pairs

Every key must be unique but values can be repeated

*/

void main() {
  int id = 101;
  String name = 'wireless monitor';
  int price = 19499;
  int stock = 1;

  final products = {
    'id': 101,
    'product': 'wireless monitor',
    'price': 19499,
    'stock': 5,
  };
  print(products.keys);
  print(products.values);
  print(products['product']);
  print(products['stock']);

  // understanding Map<k,v> k represent the key and v represent the value

  Map<String, int> productPrices = {
    'Laptop': 15000,
    'Mobile': 34900,
    'Remote': 4500,
  };

  print(productPrices);

  Map<int, String> users = {101: 'Arfat', 450: 'Atish sir', 324: 'rakesh sir'};

  print(users);

  Map<String, Object> shoppingCart = {
    'id': 102,
    'product': 'PS5',
    'categories': 'Electronic',
    'price': 70000,
    'isAvailable': true,
  };

  print(shoppingCart['id']);
  print(shoppingCart['product']);
  print(shoppingCart['price']);
  print(shoppingCart['isAvailable']);


  /*
             Map
1. what is map in dart
A map stores information as key-value pairs

Every key must be unique but values can be repeated

*/

void main() {
  int id = 101;
  String name = 'wireless monitor';
  int price = 19499;
  int stock = 1;

  final products = {
    'id': 101,
    'product': 'wireless monitor',
    'price': 19499,
    'stock': 5,
  };
  print(products.keys);
  print(products.values);
  print(products['product']);
  print(products['stock']);

  // understanding Map<k,v> k represent the key and v represent the value

  Map<String, int> productPrices = {
    'Laptop': 15000,
    'Mobile': 34900,
    'Remote': 4500,
  };

  print(productPrices);

  Map<int, String> users = {101: 'Arfat', 450: 'Atish sir', 324: 'rakesh sir'};

  print(users);

  Map<String, Object> shoppingCart = {
    'id': 102,
    'product': 'PS5',
    'categories': 'Electronic',
    'price': 70000,
    'isAvailable': true,
  };

  print(shoppingCart['id']);
  print(shoppingCart['product']);
  print(shoppingCart['price']);
  print(shoppingCart['isAvailable']);


  
  //Five ways to  Creating Maps
  final prices = <String, int>{'Mouse': 5000, 'Keyboard': 3400};

  // B. Empty set
  final cart = <int, String>{};

  // C.  using the constructor

  final user = Map<int, String>();

  // D. Constant Map
  const settings = <String,Object>{
    'theme' : 'dark',
    'language' : 'en',
  }

   try {
    final users = <String, Object?>{
      'id': 101,
      'name': 'Arfat',
      'designation': 'IT',
      'age': 26,
      'isAvailable': null,
    };

    final city = users['city'] ?? 'Not Provided';
    users['shift'] = 'Morning';
    users['shift'] = 'Evening';
    print(city);
    users.putIfAbsent('Leave', () => 'Today');
    users.remove('age');
    print(users.containsValue('Evening'));
    print(users.containsKey('Evening'));
    print(users);
  } catch (error) {
    print("Rejected: $error");
  }

     // Map properties and iteration

  final product = <String, int>{
    'Ipad': 13000,
    'Mouse': 34500,
    'Keyboard': 65000,
    'Headset': 32000,
  };

  print('Length: ${product.length}');
  print('Keys: ${product.keys}');
  print('Values: ${product.values}');
  print('Empty: ${product.isEmpty}');
  print('Entry: ${product.entries}');
  // For Each
  product.forEach((name, price) {
    print("Product: $name | price: $price");
  });

  // Entries
  for (final entry in product.entries) {
    print('${entry.key}: ${entry.value}');
  }

   final products = <int, Map<String, Object>>{
    101: {'name': 'Amul milk', 'price': 23000, 'stock': 50},
    
    102: {'name': 'Amul milk', 'price': 23000, 'stock': 50},

    103: {'name': 'Amul milk', 'price': 23000, 'stock': 50},

    104: {'name': 'Amul milk', 'price': 23000, 'stock': 50},

    105: {'name': 'Dairy milk', 'price': 10, 'stock': 200},
  };
  print(products[101]?['name']);
  print(products[102]?['stock']);


    // spread operator
    final oldProducts = ['mouse', 'keyboards'];
    final allProducts = [...oldProducts, 'PS5'];
    print(allProducts);

    // final num1 = [101, 45, 66, 788, 321, 547];
    // final num2 = [110, 87, 45, 213, 789, 543];

    // final merge = [...num1, ...num2];
    // print(merge);

    // final num1 = [101, 45, 66, 788, 321, 547];
    // final num2 = [110, 87, 45, 213, 789, 543];
    // this insert entire list as element
    // final merge = [num1, num2];
    // print(merge);

    // spread with set
    // final num1 = [101, 45, 66, 788, 321, 547];
    // final num2 = [110, 87, 45, 213, 789, 543];

    // final allIds = <int>{...num1, ...num2};
    // print(allIds);

    final original = {'mouse': 1500, 'keyboard': 2400};

    // final updated = {...original, 'Headset': 5000, 'PC': 96000};
    // nullable spread oeprator
    // final updated = {...?original, 'Headset': 5000, 'PC': 96000};

    // print(updated);

}
