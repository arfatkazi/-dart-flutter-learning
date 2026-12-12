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

