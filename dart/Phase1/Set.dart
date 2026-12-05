
/* 
  Sets and uniqueness

1. what is set?
A set is a collection that contains unique elements.
unlike a List a Set does not allow duplicate elements.

List :
1. duplicates allowed


Set:
1. set does not allow duplicates only unique values.


*/

void main() {
  final products = <String>{'mouse', 'keyboard', 'computer', 'mouse', 'PS5'};

  print(products);

  //A. Explicitly typed set
  Set<String> name = {'rahul', 'Arfat', 'Raj', 'diva'};
  Set<int> ids = {101, 643, 234};

  print(name);
  print(ids);

  // B. Type inferance

  final cities = {'Mumbai', 'Pune', 'Bangalore', 'Hyderabad'};

  print(cities);

  // C. Empty Set

  final prices = <String>{}; //this create empty set
  // final products = {}; be careful this create empty map not an empty set


  
  // D. set from the list
  final numbers = [10, 34, 25, 50, 30, 25, 66, 89, 100, 66, 450, 505, 230, 505];
  final uniqueNumber = numbers.toSet();
  print(uniqueNumber);

  // E. immutable set
  const categories = <String>{
     'Electronics',
     'clothing',
     'Books',
  };
// const set cannot be modified




 // important set operations

  // 1. add
  final products = <String>{'Mouse', 'keyobard', 'GPU', 'PS5'};

  print(products.add('Samsung galaxy s25'));
  print(products.add('Iphone 17'));
  print(products.add('Mouse'));

  products.addAll({'Headset', 'USB cable'});

  print(products);

  // remove an element
  final ids = {101, 560, 390, 245};
  print(ids.remove(560));
  print(ids.remove(999));
  print(ids);

  // contains
  print(ids.contains(101));
  print(ids.contains(560));

  // removeall and removewhere
  final prices = <int>{250, 679, 321, 267, 890};
  prices.removeAll({299, 499});
  prices.removeWhere((price) => price > 2000);

  print(prices);

  // mathematical set operations
  /* 
    1. Union 
    2. Intersection
    3. Difference
  */

  final setA = <int>{1, 2, 3, 4, 5};
  final setB = <int>{3, 4, 5, 6};

  final result1 = setA.union(setB); // union
  print('Union set: $result1');
  // real world example suppose you want to combine two product categories from two users without duplicates.
  final result2 = setA.intersection(setB);
  print('Intersection: $result2');
  // real world example suppose you want to find permission shared by two roles
  final result3 = setA.difference(setB);
  print('Difference: $result3');

  // Iterating over a set

  final prodcutIds = <int>{101, 665, 340};

  for (final id in prodcutIds) {
    print('Product ID: $id');
  }




  // converting Lists and sets

  final ids = [101, 245, 678, 432, 213];
  final uniqueIds = ids.toSet();
  final cleanList = uniqueIds.toList();
  print(uniqueIds);
  print(cleanList);





  class Product {
  final int ids;
  final String name;

  Product(this.name, this.ids);
}

void main() {
  // sets of objects
  final products = <Product>{Product('Arfat', 101), Product('Rohan', 101)};
  print(products.length);


  /*                    List                    Set 
  
  1. stores           values                  unique value
  2. duplicates       Allowed                 Not allowed
  3. indexed access   Yes                        No
  4. typical use     Product catalogue       Unique Product IDS       
  5. Example         [43,67,8]               {76,43}
  
  */ 

  final defaultActios = ['Search', 'Profile'];
  List<String>? adminActions;
  // null spread operator
  final actions = [...defaultActios, ...?adminActions];
  print(actions);

  // this is traditional approach
  // bool isPremium = true;
  // final features = <String>['Basic Support'];

  // if (isPremium) {
  //   features.add('Premium Support');
  // }

  // print(features);
  // This is new approach  collection if
  // bool isPremium = true;
  // final features = <String>['Basic Support', if (isPremium) 'Premium Support'];

  // print(features);

  // collection if else

  bool isPremium = false;

  final features = <String>[
    'Basic Support',
    if (isPremium) 'Premium Support' else 'Standard Support',
  ];

  print(features);

  final bool isAdmin = true;
  final menuItems = [
    'Dashboard',
    'Products',
    'Orders',
    if (isAdmin) 'Admin Panel',
  ];

  print(menuItems);

  // Generate Element

  final numbers = <int>[2, 4, 5, 67, 8, 9, 32, 45];

  final squares = [for (final number in numbers) number * number];

  print(squares);

  /* final prices = <int>[101, 567, 432, 7665, 342, 213, 890];

  // collection for
  // final doublePrice = [for (final price in prices) price * 2];
  // print(doublePrice);

  //collection for with if
  // final expensivePrice = [
  //   for (final price in prices)
  //     if (price >= 1500) price,
  // ];

  // print(expensivePrice);
  final colors = ['red', 'blue'];
  final sizes = ['10', '5'];

  final combination = [
    for (final color in colors)
      for (final size in sizes) '$color- $size',
  ];
  print(combination);




  */

   
/* 
  // Advanced concept 
      class Products {
  final int id;
  final String name;
  final int price;
  final isAvailable;

  const Products({
    required this.id,
    required this.name,
    required this.price,
    required this.isAvailable,
  });

  void displayInfo() {
    print('-------------');
    print('ID: $id');
    print('Product: $name');
    print('Price: $price');
    print('Isavailable: $isAvailable');
  }
}

void main() {
  final products = <Products>[
    const Products(id: 101, name: 'Keyboard', price: 12500, isAvailable: true),
    const Products(id: 102, name: 'Mouse', price: 12500, isAvailable: false),
    const Products(id: 103, name: 'Headset', price: 12500, isAvailable: true),
    const Products(id: 104, name: 'Cooler', price: 12500, isAvailable: false),
    const Products(id: 105, name: 'Xbox', price: 16900, isAvailable: true),
  ];

  final availableProduct = [
    for (final product in products)
      if (product.isAvailable) product.name,
  ];
  print(availableProduct);

  // destructing on set

  final prices = [100, 200, 500, 321];
  final [first, second, ...three] = prices;
  print(first);
  print(second);
  print(three);

  // destructing with map

  final cart = <String, Object>{
    'name': 'MB whey protein',
    'price': 3400,
    'isAvailable': true,
  };

  if (cart case {
    'name': String name,
    'price': String price,
    'isAvailable': String isAvailable,
  }) {
    print('Name: $name');
    print('price: $price');
    print('isAvailable: $isAvailable');
  }
}

  
  
  */




}
  
