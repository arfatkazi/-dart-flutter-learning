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



 */

// practicising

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
