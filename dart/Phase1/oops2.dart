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

*/

