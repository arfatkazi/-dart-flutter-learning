/* 
Mastering Dart Functions

What is a function?
A function is a reusable block of code designed to perform a specific task.

In a Flutter application, functions help you calculate prices, validate user inputs, transform data and handle user actions.


Basic syntax
returnType functionName(parameters) {
  // Function body
  return result;
}


int calculateTotal(int price, int quantity) {
  return price * quantity;
}

void main() {
  final total = calculateTotal(1500, 3);
  print(total);
}



B. Function versus method
You've already used both.
Top-level function
int square(int n) {
  return n * n;
}


Declared outside a class. Called directly.


Instance method
class Calculator {
  int square(int n) {
    return n * n;
  }
}


Declared inside a class. Called through an instance.



Your CartItem.calculateTotal() was an instance method.

C. Returning a value versus void
int multiply(int a, int b) {
  return a * b;
}

void displayMessage(String message) {
  print(message);
}





// int calculateSubtotal(int price, int quantity) {
//   return price * quantity;
// }

// double calculateDiscount(double subtotal) {
//   if (subtotal >= 5000) {
//     return subtotal * 0.10;
//   }
//   return 0.0;
// }

// double calculateFinalAmount(double subtotal, double discount) {
//   return subtotal - discount;
// }

// void displayBill({
//   required String productName,
//   required double subtotal,
//   required double discount,
//   required double finalAmount,
// }) {
//   print('Product: $productName');
//   print('SubTotal: $subtotal');
//   print('Discount: $discount');
//   print('Final Amount: $finalAmount');
//   print('--------------------------');
// }

// void main(){
//   final subtotal = calculateSubtotal(1500, 4).toDouble();
//   final keyboardSubtotal = calculateSubtotal(2000, 2).toDouble();

//   final discount = calculateDiscount(subtotal);

//   final finalAmount = calculateFinalAmount(subtotal, discount);

//   displayBill(
//     productName: 'Wireless Mouse',
//     subtotal: subtotal,
//     discount: discount,
//     finalAmount: finalAmount,
//   );


//    displayBill(
//     productName: 'Keyboard',
//     subtotal: subtotal,
//     discount: discount,
//     finalAmount: finalAmount,
//   );
// }




1. Positional, Named, Optional and Default Parameters

Required positional parameters

int calculateTotal(int price, int quantity) {
  return price * quantity;
}

void main() {
  print(calculateTotal(1500, 3));
}




calculateTotal(1500, 3); // Correct
calculateTotal(3, 1500); // Compiles, but meanings are reversed


2. Required named parameters



void displayProduct({
  required String name,
  required int price,
  required int quantity,
}) {
  print('Product: $name');
  print('Total: ${price * quantity}');
}

void main() {
  displayProduct(
    name: 'Wireless Mouse',
    price: 1500,
    quantity: 3,
  );
}
Notice the curly braces {} in the parameter declaration.

Named arguments can appear in a different order:
displayProduct(
  quantity: 3,
  name: 'Wireless Mouse',
  price: 1500,
);

Named parameters are widely used in Flutter because they make code more readable.

const Text(
  'Welcome',
  maxLines: 2,
  textAlign: TextAlign.center,
);


#.Optional positional parameters






void user(String name, [String? city]){
     print('Name: $name');
     print('City: ${city ?? 'not provided'}');
     print('------------------------------');
}


void main(){
  user('arfat');
  user('ovais','mumbai');

}

Here, String? means the value may be null.

The ?? operator supplies a fallback when the value is null.




void greet(String name, [String city = 'Mumbai']) {
  print('$name lives in $city');
} Now the optional parameter is non-nullable because it has a default value.

4. Optional named parameters
Named parameters are optional unless marked required.

void createUser({
  required String name,
  String city = 'Unknown',
  bool isActive = true,
}) {
  print('Name: $name');
  print('City: $city');
  print('Active: $isActive');
}

void main() {
  createUser(name: 'Rahul');

  createUser(
    name: 'Aisha',
    city: 'Pune',
    isActive: false,
  );
}

Here, name is mandatory, but city and isActive can be omitted.




int calculateRechargeTotal(int price, [int quantity = 1]) {
  return price * quantity;
}

double calculateCashback({
  required double subtotal,
  bool isPremium = false,
}) {
  if(isPremium){
     return subtotal * 0.10;
  }else{
     return subtotal * 0.05;
  }
   

  
}


double calculateFinalAmount(double subtotal, double cashback){
  return subtotal - cashback;
}

void displayRechargeBill({
  required String customerName,
  required double subtotal,
  required double cashback,
  String? phoneNumber,
}) {

  print('Name: $customerName');
  print('Subtotal: $subtotal');
  print('Cashback: ${cashback.toStringAsFixed(2)}');
  print('Phone number: ${phoneNumber ?? 'Not provided'}');
  print('Final Amount: ${calculateFinalAmount(subtotal, cashback)}');
  print('----------------------------------------------');

}

void main() {

  final subtotal = calculateRechargeTotal(299,3).toDouble();
  final cashback = calculateCashback(subtotal: subtotal, isPremium: true);

  

  displayRechargeBill(customerName: 'Arfat', subtotal: subtotal, cashback: cashback);
}

// closure

Function makeCounter(){
  int counter = 0;

  return(){
    counter++;
    print('Counter: $counter');
  };
}


void main(){
  final counter = makeCounter();
  counter();
  counter();
  counter();
  counter();
  counter();
  counter();
  counter();
  counter();

}

// Arrow funtion


int total(int price, int quantity) => price * quantity;


Function makeCounter() {
  int count = 0;

  return () {
    count++;
    return count;
  };
}

void main() {
  final counterA = makeCounter();
  final counterB = makeCounter();

  print(counterA());
  print(counterA());
  print(counterB());
  print(counterA());
  print(counterB());
}







Function makeCounter() {
  int count = 0;

  return () {
    count++;
    return count;
  };
}

void main() {
  final counterA = makeCounter();
  final counterB = makeCounter();

  print(counterA());
  print(counterA());
  print(counterB());
  print(counterA());
  print(counterB());
}




int Function() makeCounter() {
  int count = 0;

  return () {
    count++;
    return count;
  };
}


F. Closures with parameters

double Function(double) createDiscountCalculator(double percentage) {
  return (double price) {
    return price - (price * percentage / 100);
  };
}

void main() {
  final premiumDiscount = createDiscountCalculator(10);
  final regularDiscount = createDiscountCalculator(5);

  print(premiumDiscount(1000));
  print(regularDiscount(1000));
}






What is a higher-order function?



void greet(String name) {
  print('Hello, $name');
}

void executeGreeting(
  String name,
  void Function(String) callback,
) {
  callback(name);
}


void main(){
  executeGreeting('Arfat', greet);
}









Payment callback

void processPayment(
  int amount,
  void Function(int) onSuccess,
) {
  print('Processing payment: ₹$amount');

  onSuccess(amount);
}

void paymentSuccess(int amount) {
  print('Payment successful: ₹$amount');
}

void main() {
  processPayment(1500, paymentSuccess);
}









Higher-order functions with collections
Many Dart collection methods accept callbacks.

Consider:

void main() {
  final prices = [500, 1500, 2000, 3000];

  final expensivePrices = prices.where(
    (price) => price >= 1500,
  );

  print(expensivePrices.toList());
}



Expected output:
[1500, 2000, 3000]


The where() method is a higher-order method.

It accepts a callback that returns bool.

How callbacks work in Flutter
Flutter uses callbacks extensively for user interactions.
Button callback
ElevatedButton(
  onPressed: () {
    print('Button pressed');
  },
  child: const Text('Submit'),
)




void greet(String name){
    print('Hello, $name');
}



// void executeGreeting(
//   String name,
//   void Funtion(String) callback,
// ) {
//   callback(name);
// }


void executeGreeting(
  String name,
  void Function(String) callback,
) {
  callback(name);
}


void main(){
  executeGreeting('Arfat', greet);
}


*/







/*
Functional Programming with Collections: map(), where(), fold(), any() and every()


B. What is functional programming?
Functional programming is a programming approach that emphasizes working with functions, transforming values and reducing unnecessary state changes.

Dart supports functional programming techniques alongside object-oriented programming.

Consider this list:
final prices = [500, 1000, 1500, 2000];


Suppose you want only prices greater than ₹1,000.
Traditional approach
void main() {
  final prices = [500, 1000, 1500, 2000];
  final expensive = <int>[];

  for (final price in prices) {
    if (price > 1000) {
      expensive.add(price);
    }
  }

  print(expensive);
}


Functional approach
void main() {
  final prices = [500, 1000, 1500, 2000];

  final expensive = prices.where((price) => price > 1000);

  print(expensive.toList());
}


Both produce:
[1500, 2000]

The functional approach expresses what you want to select, rather than manually managing the output list.

C. Five essential collection methods
COLLECTION OPERATIONS — QUICK REFERENCE
map()

Transform every element into another value

[100, 200, 300]

[200, 400, 600]




where()

Keep only elements satisfying a condition

[100, 200, 300]

[200, 300]




fold()

Combine elements into a single accumulated value

[100, 200, 300]

600



any()

Check whether at least one element matches

[100, 200, 300]

true


every()

Check whether all elements match

[100, 200, 300]

false
The examples assume multiplication by two for map, values greater than 100 for where, summation for fold, at least one value above 250 for any, and all values above 100 for every.







1. map() — Transform every element


iterable.map((element) => transformation);


void main(){
      final prices = [100, 200, 300, 400];

      final finalPrices = prices.map((price) => price * 1.10).toList();

      print(finalPrices);
}




void main(){
      final prices = [100, 200, 300, 400];

      final finalPrices = prices.map((price) => price * 110 ~/ 100).toList();

      print(finalPrices);
}






// where
void main(){
  final prices = [500, 1000, 1500, 2000];
  
  final expensive = prices.where((price)=> price > 1000);
  print(expensive);
}



Real Flutter use case
Imagine a product listing screen with a price filter.
final filteredProducts = products.where(
  (product) => product.price <= maxPrice,
).toList();




3. fold() — Combine elements into one result
fold() reduces a collection into one accumulated value, starting with an initial value.
Syntax
iterable.fold(initialValue, (accumulator, element) {
  return updatedAccumulator;
});


void main(){
   final totals = [3000, 2000, 897];
   

   final grandTotal = totals.fold<int>(
    0, 
    (sum,amount) => sum + amount);


    print(grandTotal);
}





4. any() — Does at least one element match?
any() returns a Boolean.

void main() {
  final stocks = [5, 10, 0, 8];

  final hasOutOfStock = stocks.any(
    (stock) => stock == 0,
  );

  print(hasOutOfStock);
}





5. every() — Do all elements match?
every() checks whether all elements satisfy a condition.

void main() {
  final prices = [299, 500, 1500, 2000];

  final allValid = prices.every(
    (price) => price > 0,
  );

  print(allValid);
}



Combining collection methods
Professional Dart code often combines several collection operations.

void main() {
  final prices = [299, 1500, 2000, 499, 3500];

  final total = prices
      .where((price) => price >= 1000)
      .map((price) => price * 2)
      .fold<int>(0, (sum, price) => sum + price);

  print(total);
}
 */

