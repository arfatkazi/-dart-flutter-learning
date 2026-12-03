/* 
Dart Mastery — Phase 6, Lesson 34
 Abstract Classes, Interfaces, Contracts and Class Modifiers

 Today, you will learn how professional Dart developers define rules that different classes must follow, without forcing every class to use the same implementation.

This is an essential concept for Flutter architecture, API services, repositories, payment systems, notifications and automated testing.

As you requested in the previous lesson, I will mark and explain every important code element—including abstract, interface, implements, extends, @override, fields, methods, constructors, getters, parameters and polymorphism.


Understand abstract classes and abstract members.
Learn the difference between extends and implements.
Create interfaces using abstract interface class.
Understand contracts and required implementations.
Implement multiple interfaces.
Understand abstract, interface, base, final and sealed class modifiers.
Apply polymorphism through interfaces.
Use dependency inversion and test doubles.
Build a practical notification system.


1. What is an abstract class?
Imagine your application supports different kinds of employees.

Every employee has a name and must be able to calculate their salary.

However, a developer's salary calculation may differ from a manager's








3. Why can't we instantiate an abstract class?
This is invalid:
// final employee = Employee('Rahul');


Employee is abstract. It can define shared behavior and requirements without being a complete concrete implementation.

A subclass must implement the required abstract members before it can be instantiated as a concrete class.

Important: Abstract classes may have fields, constructors and fully implemented methods.

// abstract class
abstract class Employee{
  // instance field
 final String name;

//constructor
Employee(this.name);
//abstract method
 int calaculateTotal();

 void displayName(){
  print("Employee Name: $name");
 }

}

class Developer extends Employee{
   Developer(super.name);

   @override
   int calaculateTotal(){
    return 30000;
   }


}


void main(){
  final developer = Developer('Arfat');

  developer.displayName();
  print(developer.calaculateTotal());

}


C. Deep technical explanation
4. Abstract method versus concrete method
Abstract method
void send();


Has a declaration and return type, but no method body. A concrete implementation must supply behavior.


Concrete method
void send() {
  print('Sent');
}


Has an implementation that can execute.



Dart also supports abstract getters and setters, not only abstract methods. Abstract instance members are declared without method bodies. 
dart.dev


5. What is an interface?
An interface is a contract describing which instance members a type must provide.

For example, a notification interface could require every notification provider to implement a send() method.


abstract interface class NotificationSender {
  // [2] ABSTRACT METHOD
  void send(String message);
}

// [3] CONCRETE IMPLEMENTATION CLASS
class EmailSender implements NotificationSender {
  // [4] REQUIRED METHOD IMPLEMENTATION
  @override
  void send(String message) {
    print('Email: $message');
  }
}

// [5] SECOND IMPLEMENTATION CLASS
class SmsSender implements NotificationSender {
  @override
  void send(String message) {
    print('SMS: $message');
  }
}

void main() {
  // [6] INTERFACE-TYPED VARIABLE
  NotificationSender sender = EmailSender();

  // [7] POLYMORPHIC METHOD CALL
  sender.send('Welcome');

  // [8] ANOTHER IMPLEMENTATION
  sender = SmsSender();
  sender.send('Welcome');
}



 practice
// interface

abstract interface class NotificationSender{
  void send(String message);
}



class EmailSender  implements NotificationSender{
  @override
  void send(String message){
    print("Email: $message");
  }
}



class SmsSender implements NotificationSender{
  @override
  void send(String message){
    print("SMS: $message");
  }
}



void main(){
  NotificationSender sender = EmailSender();

  sender.send("Welcome to the world");

  sender.send("How are you");
}

// extends means you inherit behavior.


// implements means you promise to provide the required behavior, without inheriting its implementation.












// practice 

abstract interface class IncidentRepository {
  int get incidentCount;

  String findById(String id);
}



class MemoryIncidentRepository implements IncidentRepository{
 final Map<String,String> _incidents = {
      'INC-101': 'Fire alarm',
    'INC-102': 'Medical assistance',
  };


  @override
  int get incidentCount  => _incidents.length;
  
  @override
  String findById(String id){
    return _incidents[id] ?? 'Not Found';
  }

}

void main(){
  IncidentRepository repository  = MemoryIncidentRepository();

  print(repository.findById('INC-101'));

  print(repository.incidentCount);


  abstract interface class VolumeControl{
  int get volume;
  set volume(int newVolume);


}

class Speaker implements VolumeControl{
  int _volume = 50;

 @override
 int get volume => _volume;


@override
set volume(int newVolume){
  if(newVolume < 0 || newVolume > 100){
    throw RangeError.range(newVolume, 0, 100);

  }

  _volume = newVolume;
}
}

Implementing multiple interfaces



// FIRST INTERFACE
abstract interface class Printable{
  void printDocument();
}

// SECOND INTERFACE
abstract interface class Scannable {
  void scanDocument();
}

class MultiFunctionPrinter implements Printable, Scannable{
  @override
  void printDocument(){
       print('Printing...');
  }


   @override
  void scanDocument() {
    print('Scanning...');
  }


}

void main() {
  final printer = MultiFunctionPrinter();

  printer.printDocument();
  printer.scanDocument();
}







}*/

/*


Dart Mastery — Phase 6, Lesson 35
Lesson 35 · Started



Mixins, Composition and Reusable Behavior in Dart
Understand mixin, with, on and mixin class.
Apply multiple mixins to a single class.
Understand mixin method resolution and super.
Distinguish inheritance, interfaces, mixins and composition.
Understand dependency injection as a form of composition.
Design reusable services in realistic mobile applications.
Identify tightly coupled and poorly structured OOP code.


1. Why do we need mixins?
Imagine you are developing an application with three kinds of users:
- Customer
- Administrator
- DeliveryPartner
All three may need logging functionality.

Without mixins, you might write the same logging method in three separate classes.

That violates the DRY principle — Don't Repeat Yourself.

A mixin lets you define a behavior once and apply it to multiple classes.




mixin Logger{
  void log(String message){
     print("Log: $message");
  }
}


class Customer with Logger{
  void placeOrder() {
    log('Customer placed an order');
  }
}

class Administrator  with Logger{
  void createUser(){
    log('Administrator created a user');
  }
}


class DelieveryPartner with Logger{
  void delievery(){
    log('Deliever your order');
  }
}



void main(){
  // object creation
  final customer = Customer();
  final admin   = Administrator();
   
  customer.placeOrder(); 
  admin.createUser();
}



What is the difference between extends and with?

4. What is the difference between extends and with?
These can look similar because both make functionality available to a class.

However, they express different design intentions.

extends establishes a superclass relationship.

with applies reusable behavior supplied by a mixin.






mixin Logger{
  void log(String message){
     print("LOG: $message");
  }
}


mixin Validator{
  bool isValidName(String name){
     return name.trim().isNotEmpty;
  }
}

// Concreate class using mixin
class UserService with Logger, Validator{
   void register(String name){
       if(!isValidName(name)){
         log('Registration rejected');
         return;
       }

       log('Registered: $name');
   }
}


void main(){
  final service = UserService();
  service.register('Arfat');
  service.register('');
}







What happens when multiple mixins provide the same method?
The order of mixins matters.

Dart applies mixins from left to right, with the rightmost mixin closest to the resulting class in the method-resolution chain.


mixin First{
   void greet() {
    print('Hello from First');
  }
}


mixin Second{
    void greet() {
    print('Hello from Second');
  }
}


class Combine with First,Second{}


void main(){
  final result = Combine();

  result.greet();
}


7. Using super inside a mixin
Dart allows a mixin to use super when the appropriate superclass constraint is declared.






class Worker{
  void work(){
     print('Worker performs a task');
  }
}



mixin LoggedWork on Worker{
  @override
  void work(){
    print('Before task');
    super.work();
    print('After work');
  }
}

class Developer extends Worker with LoggedWork{

}




  void main() {
  final developer = Developer();
  developer.work();
}




class Base{
  void execute(){
    print('base');
  }
}



mixin First on Base{
  @override
  void execute(){
    print('First before');
    super.execute();
  }
}


mixin Second on Base{
  @override
  void execute(){
    print('Second before');
    super.execute();
  }
}


class Service extends Base with  First, Second{}



void main(){
  Service().execute();
}






C. Composition — Building objects from other objects
11. What is composition?
Composition means constructing one object using other objects as components.

For example:
- A car has an engine.
- An order has order items.
- A notification manager has a notification sender.
- A mobile application has repositories and services.
Consider:
class Engine {
  void start() {
    print('Engine started');
  }
}

class Car {
  final Engine engine;

  Car(this.engine);

  void startCar() {
    engine.start();
    print('Car is ready');
  }
}


The Car does not extend Engine.

Instead, it has an Engine.

This is known as the has-a relationship.










class Engine{
  void start(){
    print('Engine start');
  }
}



class Car{
  final Engine engine;
  Car(this.engine);

  void startCar(){
    engine.start();
    print('Car is ready');
  }
The Car does not extend Engine.

Instead, it has an Engine.

This is known as the has-a relationship.
} 


class Engine{
  void start(){
    print('Engine Started');
  }
}


class Car{
  final Engine engine;

  Car(this.engine);

  void startCar(){
      engine.start();
        print('Car started');
      
  }

}


void main(){
  final engine = Engine();

  final car = Car(engine);


  car.startCar();
}









Real Flutter development use cases
Understanding these concepts prepares you for Flutter architecture.
Technique	Flutter application example
Inheritance	Creating a StatefulWidget subclass
Mixin	Reusing framework lifecycle or animation-related behavior, where supported
Interface	Defining a repository contract for data access
Composition	Providing a repository to a ViewModel
Dependency injection	Supplying fake API clients during testing

 */

/*











 

 */

/*            OOP PRACTICES STARTS FROM HERE                   */

/* 


// practice 1
 
class Product{
 String product;
  int price;
  int quantity;


  Product({
    required this.product,
    required this.price,
    required this.quantity,
  });

void displayDetails(){
  print(' Product: $product');
  print(' Price: ₹$price');
  print(' Quantity: $quantity');

}


int calculateTotal(){
  return price * quantity;
}



}


void main(){
  final product = Product(product: 'Wireless Mouse', price: 1500, quantity: 5);

  product.displayDetails();

  final total = product.calculateTotal();
  
  print(" Total: $total");
  
}











// practice 2

class Employee {
  String name;
  int id;
  String department;
  int salary;

  Employee({
    required this.name,
    required this.id,
    required this.department,
    required this.salary,
  });

  void displayInfo() {
    print('-----------------');
    print('Employee ID: $id');
    print('Name: $name');
    print('Department: $department');
    print('Monthly Salary: ₹$salary');
  }

  int calculateAnnualSalary() {
    return salary * 12;
  }
}

void main() {
  final emp1 = Employee(
    name: 'Rahul',
    id: 101,
    department: 'IT',
    salary: 30000,
  );
  final emp2 = Employee(
    name: 'Mufiq',
    id: 102,
    department: 'HR',
    salary: 45000,
  );

  emp1.displayInfo();
  final empAnnual1 = emp1.calculateAnnualSalary();

  print('Annual Salary: $empAnnual1');

  emp2.displayInfo();
  final empAnnual2 = emp2.calculateAnnualSalary();
  print('Annual Salary: $empAnnual2');
}












// practice 3
class Product {
  final int id;
  final String name;
  final int price;
  final String category;
  final int discount;
  final String? description;

  Product({
    required this.id,
    required this.name,
    required this.price,
    this.category = 'General',
    this.discount = 0,
    this.description,
  });

  int calculateFinalPrice() {
    return price - discount;
  }

  bool isDiscounted() {
    if (discount > 0) {
      return true;
    }

    return false;
  }

  void displayDetails() {
    print(' ID: $id');
    print(' Name: ${name.trim()}');
    print(' Category: $category');
    print(' Description: ${description ?? 'Not Provided'}');
    print(' Original Price: ₹${price.toStringAsFixed(2)}');
    print(' Discount: $discount');
    print(' Final Price: ₹${calculateFinalPrice()}');
    print(' Discounted: ${isDiscounted()}');
    print('-----------------------------------------');
  }
}

void main() {
  final product1 = Product(
    id: 101,
    name: 'Wireless Mouse',
    price: 1500,
    category: 'Electronics',
    description: 'Wireless gaming mouse',
    discount: 300,
  );

  final product2 = Product(id: 102, name: 'Keyboard', price: 2000);

  product1.displayDetails();
  product2.displayDetails();
}






// practice 4

class AppConfig {
  final String appName;
  final String version;
  final bool isDarkMode;
  final int maxLoginAttempts;

  const AppConfig({
    required this.appName,
    required this.version,
    this.isDarkMode = false,
    this.maxLoginAttempts = 3,
  });


 


  void displayConfig() {
    print('App Name: $appName');
    print('Version: $version');
    print('Dark Mode: $isDarkMode');
    print('Max Login Attempt: $maxLoginAttempts');
    print('-------------------------------------');

  }
}



void main(){
  const config1 = AppConfig(appName: 'MyShop', version: '1.0.0');
  const config2 = AppConfig(appName: 'MyShop', version: '1.0.0', isDarkMode: true, maxLoginAttempts: 5);
  
  config1.displayConfig();
  config2.displayConfig();
  print(identical(config1, config2));
  

}




// Practice 5


class Product {
  final int id;
  final String name;
  final int price;
  final String category;
  final int stock;
  final bool isFeatured;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    this.category = 'General',
    this.stock = 0,
    this.isFeatured = false,
  });

  // bool isAvailable() {
  //   // if (stock > 0) {
  //   //   return true;
  //   // }
  //   // return false;
  //   bool isvalid => true
  // }

  bool isAvailable() => stock > 0;
  int calculateStockValue() {
    return price * stock;
  }

  void displayDetails() {
    print(' ID: $id');
    print(' Product Name: $name');
    print(' Price: ₹$price');
    print(' Category: $category');
    print(' Stock: $stock');
    print(' Featured: $isFeatured');
    print(' Available: ${isAvailable()}');
    print(' Total Stock: ${calculateStockValue()}');
    print('--------------------------------------');
  }
}

void main() {
  const List<Product> products = [
    Product(
      id: 101,
      name: 'Wireless Mouse',
      price: 1500,
      category: 'Electronics',
      stock: 5,
      isFeatured: true,
    ),
    Product(
      id: 102,
      name: 'Keyboard',
      price: 2000,
      category: 'Electronics',
      stock: 0,
      isFeatured: false,
    ),
    Product(
      id: 103,
      name: 'USB Cable',
      price: 299,
      category: 'Electronics',
      stock: 10,
      isFeatured: false,
    ),
  ];

  // print(products);
  for (final product in products) {
    product.displayDetails();
    print('Total: ₹${product.calculateStockValue()}');
  }
}





// Practice 5


class Product {
  final int id;
  final String name;
  final int price;
  final String category;
  final int stock;
  final bool isFeatured;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    this.category = 'General',
    this.stock = 0,
    this.isFeatured = false,
  });


  bool isAvailable() => stock > 0;
  int calculateStockValue() {
    return price * stock;
  }

  void displayDetails() {
    print(' ID: $id');
    print(' Product Name: $name');
    print(' Price: ₹$price');
    print(' Category: $category');
    print(' Stock: $stock');
    print(' Featured: $isFeatured');
    print(' Available: ${isAvailable()}');
    print(' Total Stock: ${calculateStockValue()}');
    print('--------------------------------------');
  }
}

void main() {
  const List<Product> products = [
    Product(
      id: 101,
      name: 'Wireless Mouse',
      price: 1500,
      category: 'Electronics',
      stock: 5,
      isFeatured: true,
    ),
    Product(
      id: 102,
      name: 'Keyboard',
      price: 2000,
      category: 'Electronics',
      stock: 0,
      isFeatured: false,
    ),
    Product(
      id: 103,
      name: 'USB Cable',
      price: 299,
      category: 'Electronics',
      stock: 10,
      isFeatured: false,
    ),
  ];

  // print(products);
  for (final product in products) {
    product.displayDetails();
    print('Total: ₹${product.calculateStockValue()}');
  }
}


// Practice 6

class Product {
  final int id;
  final String name;
  final int price;
  final int stock;

  Product({
    required this.name,
    required this.id,
    required this.price,
    required this.stock,
  }) {
    if (name.trim().isEmpty) {
      throw ArgumentError('Product name cannot be empty');
    }

    if (id <= 0) {
      throw ArgumentError('Product ID must be greater than zero');
    }

    if (price < 0) {
      throw ArgumentError('Price cannot be negative');
    }

    if (stock < 0) {
      throw ArgumentError('Stock cannot be negative');
    }

    

  }

  bool isAvailable() => stock > 0;

  int calculateStockValue() {
    return price * stock;
  }

  void displayDetails() {
    print(' ID: $id');
    print(' Product Name: $name');
    print(' Price: ₹$price');
    print(' Stock: $stock');
    print(' Available: ${isAvailable()}');
    print(' Total Stock: ${calculateStockValue()}');
    print('--------------------------------------');
  }
}

void main() {
  try {
    final List<Product> products = [
      Product(
        id: 0,
        name: 'Wireless Mouse',
        price: 1500,
        stock: 5,
      ),
      Product(
        id: 102,
        name: 'Keyboard',
        price: 2000,
        stock: 0,
      ),
      Product(
        id: 103,
        name: 'USB Cable',
        price: 299,
        stock: 10,
      ),
    ];


    for(final product in products){
      product.displayDetails();
    }
  } catch (error) {
     print('Rejected: $error');
  }
}






// Practice 6 improved version

class Product {
  final int id;
  final String name;
  final int price;
  final int stock;

  Product({
    required this.name,
    required this.id,
    required this.price,
    required this.stock,
  }) {
    if (name.trim().isEmpty) {
      throw ArgumentError('Product name cannot be empty');
    }

    if (id <= 0) {
      throw ArgumentError('Product ID must be greater than zero');
    }

    if (price < 0) {
      throw ArgumentError('Price cannot be negative');
    }

    if (stock < 0) {
      throw ArgumentError('Stock cannot be negative');
    }
  }

  bool isAvailable() => stock > 0;

  int calculateStockValue() {
    return price * stock;
  }

  void displayDetails() {
    print(' ID: $id');
    print(' Product Name: $name');
    print(' Price: ₹$price');
    print(' Stock: $stock');
    print(' Available: ${isAvailable()}');
    print(' Total Stock: ${calculateStockValue()}');
    print('--------------------------------------');
  }
}

void main() {
  try {
    final product1 = Product(
      id: 0,
      name: 'Wireless Mouse',
      price: 1500,
      stock: 5,
    );

    product1.displayDetails();
  } catch (error) {
    print('Rejected: $error');
  }

  try {
    final product2 = Product(id: 102, name: 'Keyboard', price: 2000, stock: 0);
    product2.displayDetails();

  } catch (error) {
    print('Rejected: $error');
  }

  try {
    final product3 = Product(id: 103, name: 'USB Cable', price: 299, stock: 10);
    product3.displayDetails();

  } catch (error) {
    print('Rejected: $error');
  }

  try {
    final product4 = Product(id: 103, name: 'Mixer', price: -1299, stock: 10);
    product4.displayDetails();

  } catch (error) {
    print('Rejected: $error');
  }


  try {
    final product5 = Product(id: 105, name: '    ', price: 3200, stock: 10);
    product5.displayDetails();

  } catch (error) {
    print('Rejected: $error');
  }

  
  try {
    final product6 = Product(id: 105, name: 'Mouse', price: 3200, stock: -10);
    product6.displayDetails();

  } catch (error) {
    print('Rejected: $error');
  }
}





// Practice 7
class CartItem {
  final String productName;
  final int price;
  int _quantity;

  CartItem({
    required this.productName,
    required this.price,
    required int quantity,
  }) : _quantity = quantity {
    if (productName.trim().isEmpty) {
      throw ArgumentError('Product cannot be empty');
    }

    if (price < 0) {
      throw ArgumentError('Price cannot be negative');
    }

    if (_quantity < 0) {
      throw ArgumentError("Quantity cannot be negative");
    }
  }

  int get quantity => _quantity;

  void increaseQuantity() {
    _quantity++;
  }

  void decreaseQuantity() {
    if (_quantity > 0) {
      _quantity--;
    }
  }

  int calculateTotal() {
    return price * quantity;
  }

  void displayDetails() {
    print(' Product: $productName');
    print(' Price: $price');
    print(' Quantity: $quantity');
    print(' Total: ${calculateTotal()}');
  }
}

void main() {
  try {
    final cart1 = CartItem(
      productName: 'Wireless Mouse',
      price: 1500,
      quantity: 2,
    );
    cart1.increaseQuantity();
    cart1.increaseQuantity();
    cart1.decreaseQuantity();

    // Display the final state.
    cart1.displayDetails();
  } catch (error) {
    print('Rejected: $error');
  }

  try {
    final cart2 = CartItem(
      productName: 'Wireless Mouse',
      price: 1500,
      quantity: -12,
    );
    cart2.increaseQuantity();
    cart2.increaseQuantity();
    cart2.decreaseQuantity();

    // Display the final state.
    cart2.displayDetails();
  } catch (error) {
    print('Rejected: $error');
  }

  try {
    final cart3 = CartItem(
      productName: '    ',
      price: 1500,
      quantity: -12,
    );
    cart3.increaseQuantity();
    cart3.increaseQuantity();
    cart3.decreaseQuantity();

    // Display the final state.
    cart3.displayDetails();
  } catch (error) {
    print('Rejected: $error');
  }

  try {
    final cart4 = CartItem(
      productName: 'wireless network',
      price: 1500,
      quantity: 0,
    );
    cart4.increaseQuantity();
    cart4.increaseQuantity();
    cart4.decreaseQuantity();
    cart4.decreaseQuantity();


    // Display the final state.
    cart4.displayDetails();
  } catch (error) {
    print('Rejected: $error');
  }
}






// Practice 8


class CartItem {
  final String productName;
  final int price;
  int _quantity;

  CartItem({
    required this.productName,
    required this.price,
    required int quantity,
  }): _quantity = quantity {
    if (productName.trim().isEmpty) {
      throw ArgumentError('Product cannot be empty');
    }

    if (price < 0) {
      throw ArgumentError('Price cannot be negative');
    }

    if (_quantity < 0) {
      throw ArgumentError("Quantity cannot be negative");
    }
  }

  int get quantity => _quantity;

  void increaseQuantity() {
    _quantity++;
  }

  void decreaseQuantity() {
    if (_quantity > 0) {
      _quantity--;
    }
  }

  int calculateTotal() {
    return price * quantity;
  }

  void displayDetails() {
    print(' Product: $productName');
    print(' Price: $price');
    print(' Quantity: $quantity');
    print(' Total: ${calculateTotal()}');
  }
}

class ShoppingCart {
  final List<CartItem> _items = [];

  int get itemCount => _items.length;

  void addItem(CartItem item) {
    _items.add(item);
  }

  int calculateGrandTotal() {
    int total = 0;

    for (final item in _items) {
      total += item.calculateTotal();
    }
    return total;
  }

  void displayCart() {
    for (final item in _items) {
      item.displayDetails();
    print('--------------------------');
    }
    print('Item Count: $itemCount');
    print('Grand Total: ${calculateGrandTotal()}');
  }
}

void main() {
  try {
     // CREATE THREE CartItem OBJECTS
    final mouse = CartItem(
      productName: 'Wireless Mouse',
      price: 1500,
      quantity: 2,
    );

    final keyboard = CartItem(
      productName: 'Keyboard',
      price: 2000,
      quantity: 1,
    );

    final cable = CartItem(
      productName: 'USB Cable',
      price: 299,
      quantity: 3,
    );

   final cart = ShoppingCart();

   cart.addItem(mouse);
   cart.addItem(keyboard);
   cart.addItem(cable);



   cart.displayCart();




  

    

  } catch (error) {
    print('Rejected: $error');
  }
}


// Practice 9



*/

/*

Advanced Constructors, Object Equality, Immutability and Professional OOP Design


Default, generative and named constructors.
Initializer lists and redirecting constructors.
Factory constructors and object caching.
Constant constructors and canonicalization.
Object identity versus value equality.
Overriding operator == and hashCode.
Immutable models and copyWith().
toString() and debugging.
OOP design principles and practical refactoring.
Building a production-style incident model.

1. Why do we need advanced constructors?


class Student {
  final String name;
  final int age;

  Student(this.name, this.age);
}

For example, you might create a user:
- From direct input.
- As a guest.
- From a JSON response.
- From an existing cached instance.
- As a compile-time constant.

verview of Dart constructors
Constructor	Main purpose
Default	Automatically supplied when no constructor is declared
Generative	Creates and initializes an instance
Named	Provides an explicitly named creation path
Redirecting	Delegates initialization to another constructor
Factory	Controls instance creation or returns an existing instance/subtype
const	Permits compile-time constant object creation
Primary	Provides concise constructor syntax in newer Dart versions

The first six are especially important for your current learning stage.


3. Generative constructors

A generative constructor normally creates a new instance and initializes its fields.


// [1] CLASS
class Product {
  // [2] INSTANCE FIELDS
  final String name;
  final int pricePaise;

  // [3] GENERATIVE CONSTRUCTOR
  Product(this.name, this.pricePaise);
}

// [4] PROGRAM ENTRY POINT
void main() {
  // [5] OBJECT CREATION
  final product = Product('Mouse', 49900);

  // [6] FIELD ACCESS
  print(product.name);
  print(product.pricePaise);
}





4. Named constructors

class User {
  final String name;
  final bool isGuest;

  // [1] UNNAMED CONSTRUCTOR
  User(this.name) : isGuest = false;

  // [2] NAMED CONSTRUCTOR
  User.guest()
      : name = 'Guest',
        isGuest = true;
}

void main() {
  // [3] NORMAL CONSTRUCTION
  final first = User('Rahul');

  // [4] NAMED CONSTRUCTION
  final second = User.guest();

  print('${first.name}: ${first.isGuest}');
  print('${second.name}: ${second.isGuest}');
}


5. Constructor initializer lists


class Rectangle {
  // [1] FINAL FIELDS
  final double width;
  final double height;
  final double area;

  // [2] CONSTRUCTOR WITH INITIALIZER LIST
  Rectangle(double width, double height)
      : width = width,
        height = height,
        area = width * height {
    // [3] CONSTRUCTOR BODY
    print('Rectangle initialized');
  }
}

void main() {
  final rectangle = Rectangle(10, 5);

  print(rectangle.area);
}


6. Redirecting constructors

class Point {
  final int x;
  final int y;

  // [1] PRIMARY GENERATIVE CONSTRUCTOR
  Point(this.x, this.y);

  // [2] REDIRECTING NAMED CONSTRUCTOR
  Point.origin() : this(0, 0);

  // [3] ANOTHER REDIRECTING CONSTRUCTOR
  Point.onXAxis(int x) : this(x, 0);
}

void main() {
  final origin = Point.origin();
  final point = Point.onXAxis(5);

  print('${origin.x}, ${origin.y}');
  print('${point.x}, ${point.y}');
}



7. Factory constructors

Return a newly constructed instance.
Return a cached instance.
Return an instance of an appropriate subtype.
Perform processing before delegating to a generative constructor.




class Logger {
  // [1] INSTANCE FIELD
  final String name;

  // [2] STATIC PRIVATE CACHE
  static final Map<String, Logger> _cache = {};

  // [3] PRIVATE GENERATIVE CONSTRUCTOR
  Logger._internal(this.name);

  // [4] FACTORY CONSTRUCTOR
  factory Logger(String name) {
    // [5] CACHE LOOKUP OR OBJECT CREATION
    return _cache.putIfAbsent(
      name,
      () => Logger._internal(name),
    );
  }

  // [6] INSTANCE METHOD
  void log(String message) {
    print('[$name] $message');
  }
}

void main() {
  final first = Logger('API');
  final second = Logger('API');

  print(identical(first, second));

  first.log('Connected');
}



8. Factory constructors and input validation

class Product {
  final String name;
  final int pricePaise;

  // PRIVATE GENERATIVE CONSTRUCTOR
  Product._(this.name, this.pricePaise);

  // FACTORY CONSTRUCTOR
  factory Product(String name, int pricePaise) {
    final cleanedName = name.trim();

    if (cleanedName.isEmpty) {
      throw ArgumentError('Name is required');
    }

    if (pricePaise < 0) {
      throw ArgumentError('Price cannot be negative');
    }

    return Product._(cleanedName, pricePaise);
  }
}

void main() {
  final product = Product(' Mouse ', 49900);
  print(product.name);
}


Immutability, copyWith() and professional models

What is an immutable object?

class Incident {
  final String id;
  final String title;
  final bool resolved;

  const Incident({
    required this.id,
    required this.title,
    this.resolved = false,
  });
}

Understanding copyWith()


class Incident {
  // [1] IMMUTABLE FIELDS
  final String id;
  final String title;
  final bool resolved;

  // [2] CONST CONSTRUCTOR
  const Incident({
    required this.id,
    required this.title,
    this.resolved = false,
  });

  // [3] COPY METHOD
  Incident copyWith({
    String? title,
    bool? resolved,
  }) {
    // [4] NEW OBJECT
    return Incident(
      id: id,
      title: title ?? this.title,
      resolved: resolved ?? this.resolved,
    );
  }
}

void main() {
  // [5] ORIGINAL OBJECT
  const original = Incident(
    id: 'INC-101',
    title: 'Fire alarm',
  );

  // [6] UPDATED OBJECT
  final updated = original.copyWith(
    resolved: true,
  );

  print(original.resolved);
  print(updated.resolved);
  print(identical(original, updated));
}


false
true
false

18. How does copyWith() work?
Look at this line:
title: title ?? this.title,

It means:
- If the caller supplies a non-null title, use it.
- Otherwise, keep the object's existing title.
And:
resolved: resolved ?? this.resolved,

means the same thing for the resolved state.

Important limitation: This simple copyWith pattern cannot distinguish “parameter omitted” from “explicitly set a nullable field to null.” For nullable model properties, you'll later learn techniques using sentinels, wrapper types or code generators.

19. Why immutability matters in Flutter
Flutter interfaces are rebuilt from state.

When an application's state changes, creating a new immutable model can make the transition easier to track, compare and test.

For example:

IMMUTABLE STATE TRANSITION

Original incident

INC-101

(Open)

resolved = false

New incident object

INC-101

(Resolved)

resolved = true

original.copyWith(resolved: true) creates a new value without changing the original.

This pattern is useful in state-management approaches including Riverpod, Bloc and immutable ViewModel state.

However, immutability alone does not automatically trigger a Flutter UI rebuild; that still depends on the state-management and notification mechanism.
20. Overriding toString()
By default, printing a custom object may show something resembling:
Instance of 'Product'

A useful toString() method makes debugging easier.

class Product {
  final String name;
  final int pricePaise;

  const Product(this.name, this.pricePaise);

  // [1] STRING REPRESENTATION OVERRIDE
  @override
  String toString() {
    return 'Product(name: $name, pricePaise: $pricePaise)';
  }
}

void main() {
  final product = Product('Mouse', 49900);
  print(product);
}

Expected output:
Product(name: Mouse, pricePaise: 49900)

A toString() representation is particularly useful in logs and debugging.

Be careful not to include passwords, authentication tokens or other secrets in diagnostic output.







E. Interactive identity and equality challenge
Explore the comparison
- Identity
- Value equality
- Const
  Current selection unavailable.
F. Professional OOP design
21. Single Responsibility Principle
The Single Responsibility Principle (SRP) encourages designing a component around one cohesive responsibility or reason to change.

Consider this overly broad class:
class IncidentManager {
  void validateIncident() {}
  void saveToDatabase() {}
  void sendSms() {}
  void renderUi() {}
}

It combines validation, persistence, notifications and presentation.

A better design may separate those concerns:
class IncidentValidator {
  bool isValid(String title) => title.trim().isNotEmpty;
}

abstract interface class IncidentRepository {
  void save(String title);
}

abstract interface class NotificationSender {
  void send(String message);
}

A higher-level service can compose these dependencies.

This reduces coupling and makes each component easier to test.
22. Common OOP principles
Principle	Meaning	Dart example
Encapsulation	Control access to internal state	Private fields and validated methods
Abstraction	Expose a meaningful contract	abstract interface class
Inheritance	Specialize an existing type	Developer extends Employee
Polymorphism	Use common types with varying implementations	List<NotificationSender>
Composition	Assemble objects from dependencies	IncidentService(repository)
Immutability	Represent updates with new values	copyWith()
Dependency inversion	High-level logic depends on abstractions	Repository interfaces


A useful professional rule is to choose the simplest design that preserves correctness and supports foreseeable change.

You don't need an interface, abstract class, factory and mixin for every model.






 */
