/*
// Sequential concept

Future<String> fetchUser() async {
  await Future.delayed(const Duration(seconds: 2));

  return 'Arfat';
}

Future<String> fetchProduct() async {
  await Future.delayed(const Duration(seconds: 3));

  return 'Mouse, keyboard';
}

Future<void> main() async {
  final stopWatch = Stopwatch()..start();
  final userFuture = await fetchUser();
  final productFuture = await fetchProduct();

  Stopwatch().stop();

  print('user: $userFuture');
  print('Products: $productFuture');
  print('Elapsed: ${stopWatch.elapsedMilliseconds}ms');
}




// concurrent concept

Future<String> fetchUser() async {
  await Future.delayed(const Duration(seconds: 2));

  return 'Arfat';
}

Future<String> fetchProduct() async {
  await Future.delayed(const Duration(seconds: 3));

  return 'Mouse, keyboard';
}

Future<void> main() async {
  final stopWatch = Stopwatch()..start();
  final userFuture = fetchUser();
  final productFuture = fetchProduct();

  final user = await userFuture;
  final products = await productFuture;

  Stopwatch().stop();

  print('user: $user');
  print('Products: $products');
  print('Elapsed: ${stopWatch.elapsedMilliseconds}ms');
}

Future<int> fetchPrice(String name, int delayMilliseconds, int price) async {
  await Future.delayed(Duration(milliseconds: delayMilliseconds));
  print('Finished loading $name');
  return price;
}

Future<void> main() async {
  final prices = await Future.wait<int>([
    fetchPrice('Mouse', 900, 15000),
    fetchPrice('Keyboard', 300, 2000),
    fetchPrice('Headset', 600, 4500),
  ]);

  print('Price: $prices');
}


import 'dart:async';

Future<String> fetchUser() async {
  await Future.delayed(const Duration(milliseconds: 300));

  return 'Arfat';
}

Future<List<String>> fetchProduct() async {
  await Future.delayed(const Duration(milliseconds: 500));

  return ['Motherboard', 'Laptop'];
}

Future<int> fetchCartTotal() async {
  await Future.delayed(const Duration(milliseconds: 400));
  return 4500;
}

Future<void> main() async {
  final (user, products, total) = await (
    fetchUser(),
    fetchProduct(),
    fetchCartTotal(),
  ).wait;

  print('User: $user');
  print('Products: $products');
  print('Cart Total: $total');
}

*/
