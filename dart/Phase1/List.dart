/*
   List 
   what is a list?
   A list is an ordered collection of elements
   list maintain element orders
   Allow duplicate values
   Uses zero-based indexing
   can contain elements of a specified type
   can be growable or fixed-length
   
  void main() {
  final products = ['wireless monitor', 'Keyboard', 'Gaming monitor'];
  // give you a whole product
  // print(products);
  // This is called indexing
  // print(products[0]);
  // print(products[1]);

  // print(products[3]);  it'll give you error

  // different types of dart list

  //A. Typed list

  // List<String> names = ['Rahul', 'Arfat', 'Deveshh'];
  // List<int> prices = [445, 789, 213, 378];

  // List<double> rating = [4.5, 1.5, 9.0, 4.3];

  // b. Type inference

  // final prices = [100, 200, 300];

  // prices.add(500);  this is allowed to do
  // prices = [600, 900];  this is not allowed it'll give you compiled error

  // print(prices);

  // c. Empty List

  // final users = <String>[];
  // users.add('arfat');
  // users.add('Shravan sir');

  // print(users);

  // d. Constant list
  // const cities = ['Mumbai', 'Thane', 'Pune', 'Thailand'];
  // cities.add('chennai'); it'll give unsupported operation
  // print(cities);

  
  // E.  Fixed-length list

  final scores = List<int>.filled(3, 0);
  // scores.add(400); it'll give you error
  // scores[0] = 90;
  // scores[1] = 30;
  // print(scores);

  // 4. Important list properties

  final products = ['mouse', 'keyboard', 'Headset'];
  print(products.length);
  print(products.first);
  print(products.last);
  print(products.isEmpty);
  print(products.isNotEmpty);

  // 5. adding elemens to a list
  products.addAll(['PS5', 'XBOX360']);

  products.insert(1, 'Controller');
  print(products);

  // 6. updating elements

  products[1] = 'PS5 controller';

  print(products);

  products.remove('XBOX360');
  products.removeAt(0);
  products.removeLast();
  products.removeWhere((product) => product == 'Headset');
  // products.clear();
  print(products);

  print(products.contains('mouse'));
  print(products.indexOf('keyboard'));
  print(products.indexOf('optic fibre'));
  
}


void main(){
   // it modified the original list
  prices.sort();
  print('Ascending  $prices');

  prices.sort((a, b) => b.compareTo(a));

  print('Descending $prices');
  //traditional for loop
  for (int i = 0; i < prices.length; i++) {
    print(prices[i]);
  }
}

void main() {
  final prices = [101, 400, 302, 678, 199, 77];

  // modern for in loop
  // for (final price in prices) {
  //   print(price);
  // }

  // for each loop
  prices.forEach((price) {
    print(price);
  });
}



// List assignment
final prices = <int>[1500, 4500, 3200, 7800, 4200, 500];
  print('Original prices: $prices');
  prices.add(999);
  prices.insert(1, 499);
  prices.remove(299);
  prices[0] = 1800;
  print(prices.contains(2000));
  prices.sort();
  prices.sort((a, b) => b.compareTo(a));
  print(prices);
  print('Final updated prices: $prices');
}

*/
