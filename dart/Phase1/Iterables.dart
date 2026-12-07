/* import 'dart:math'; 
class Product {
  final String name;
  final int price;

  const Product(this.name, this.price);
}
void main() {
  // final numbers = <int>[101, 345, 32, 78, 213, 20, 11, 17];

  // Iterable<int> result = numbers.where(
  //   (number) => number > 20,
  // );
  // final result = numbers.where((numbers) {
  //   print("checking $numbers");
  //   return numbers > 3;
  // });
  // print('file created');
  // print(result.toList());

  // final filtered = numbers.where((n) => n > 3);

  // print(filtered.toList());
  // print(filtered.toList());

  // final numbers = <int>[101, 345, 32, 78, 213, 20, 11, 17];
  //  final prices = [299, 499, 1500, 2000, 3500];

  // final products = [
  //   'Mouse',
  //   'Keyboard',
  //   'Headset',
  //   'Monitor',
  //   'USB Cable',
  // ];

  // final featured = products.take(3).toList();
  // print(featured);

  //  final prices = [299, 499, 1500, 2000, 3500];

  //  final lap = prices.skip(3).toList();
  //  print(lap);

  //  final expensive = prices.firstWhere(
  //   (price) => price >= 1000,
  //   orElse: () => -1,
  //   //Without orElse, firstWhere() throws a StateError if no matching element exists
  //  );

  // final result = prices.lastWhere(
  //   (price) => price > 1500,
  //   orElse: () => -1,

  // );

  // final id = prices.singleWhere(
  //   (value) => value == 499,
  // );
  //  print(result);
  // print(id);

  // Pagination example
  //  final pageSize = 10;
  // final pageNumber = 2;

  // var products;
  // final page = products
  //     .skip((pageNumber - 1) * pageSize)
  //     .take(pageSize)
  //     .toList();

  //   This provides simple in-memory pagination.

  // For very large datasets, production applications often use server-side pagination rather than loading everything into memory.

  // takeWhile() and skipWhile()
  // These methods process the beginning of an Iterable based on a condition.

  //  final numbers = [1, 2, 3, 4, 5];

  //  print(
  //   numbers.takeWhile( (n) => n < 4).toList(),
  //  );

  //  print(
  //       numbers.skipWhile( (n) => n < 4).toList(),
  //  );

  final orders = <List<int>>[
    [101, 102],
    [103, 104],
    [105],
  ];

  // final allIds = orders.expand((order) => order ).toList();

  // print(allIds);

  //   map() vs expand()
  // COLLECTION TRANSFORMATION
  // map()

  // [[1, 2], [3, 4]]

  // [[2, 4], [6, 8]]
  // Preserves the nested structure in this example

  // expand()

  // [[1, 2], [3, 4]]

  // [1, 2, 3, 4]
  // Flattens one level

  // final result = orders.expand(

  //   (order) => order.map((id) => id * 10 ),
  // );

  // print(result);

  final electronics = ['Mouse', 'Keyboard'];
  final accessories = ['Cable', 'Charger'];
  final ids = [101, 102, 101, 103, 102];
  final result = electronics.followedBy(accessories);
  final combined = [...electronics, ...accessories];
  // print(result.toList());
  // print('spread  operator ${combined}');
  final uniqueIds = ids.toSet();

  print(uniqueIds);


  


  final products = [
    const Product('Mouse', 1500),
    const Product('Keyboard', 2000),
    const Product('Cable', 299),
  ];

  // products.sort(
  //   (a, b) => a.price.compareTo(b.price),
  // );
  products.sort(
    (a,b) => a.price.compareTo(b.price),
  );
  for (final product in products) {
    print('${product.name}: ₹${product.price}');
  }
}   */

class Product {
  final int id;
  final String name;
  final int price;
  final int stock;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
  });
}

void main() {
  final products = [
    const Product(id: 101, name: 'Mouse', price: 1500, stock: 5),
    const Product(id: 102, name: 'Keyboard', price: 2000, stock: 0),
    const Product(id: 103, name: 'Headset', price: 3500, stock: 3),
  ];


  // available product
  final available = products
      .where( (products) => products.stock > 0)
      .toList();


// found
   final found = products.firstWhere(
      (product) => product.id == 102,
   );

  print('Found: ${found.name}');

  for(final product in available){
    print('Available: ${product.name}');
  }





 /* Part 5 — Performance and Choosing the Right Method
    14. Basic time complexity
        Understanding time complexity helps you make appropriate collection choices.
        Operation	Typical complexity	Explanation
        list[index]	O(1)	Direct indexed access
        list.contains(value)	O(n)	May scan the List
        list.firstWhere()	O(n)	Searches until a match
        list.where() full evaluation	O(n)	Visits all elements
        list.map() full evaluation	O(n)	Transforms all elements
        list.sort()	O(n log n) typical	Sorts the List
        set.contains(value)	O(1) average	Hash-based membership lookup
        map[key]	O(1) average	Hash-based key lookup

These are common expectations for ordinary Dart collections, not universal guarantees for every custom implementation or worst-case input.
*/




}


