/*

import 'dart:async';

// Future<int> calculatePrice() async {
//   return 1500;
// }

void main() {
  final price = Future<int>.value(1500);
  price.then((value) {
    print('Product price: $value');
  });
  print('Price request created');
}
*/
/*
void main() {
  final product = Future<String>.delayed(
    const Duration(seconds: 2),
    () => 'Wireless Monitor',
  );

  product.then((name) {
    print('Loaded product: $name');
  });

  print('Loading started.....');
}
*/

/*

// Future<String> fetchProduct() async {
//   return Future<String>.error(StateError('Product unavailable.'));
// }

// Future<void> main() async {
//   try {
//     final product = await fetchProduct();
//     print(product);
//   } on StateError catch (error) {
//     print('Failed: ${error.message}');
//   }
// }

Future<String> fetchUsername() {
  return Future<String>.delayed(const Duration(seconds: 2), () => 'Arfat');
}

void main() {
  print('Fetching user.....');

  fetchUsername().then((username) {
    print('Username: $username');
  });

  print('Other work continues');
}


// Future<int> fetchPrice() {
//   return Future<int>.value(1500);
// }

// Future<void> main() async {
//   final discountedPrice = fetchPrice().then((price) {
//     return price - 300;
//   });

//   final result = await discountedPrice;
//   print('Final price: $result');
// }

// Future<int> fetchPrice() {
//   return Future<int>.value(1000);
// }

// Future<void> main() async {
//   await fetchPrice()
//       .then((price) {
//         print('Original price: $price');
//         return price * 2;
//       })
//       .then((price) {
//         print('After doubling: $price');
//         return price - 300;
//       })
//       .then((price) {
//         print('Final Price: $price');
//       });
// }

*/

