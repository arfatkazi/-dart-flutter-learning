/*

Phase 6 — Object-Oriented Programming

Lessons 31–36

LESSON COVERAGE

Lesson 31 starting · 0 of 6 Phase 6 lessons certified

Phase 6 curriculum
Lesson	Topic
31	Classes, objects, fields, methods and constructors
32	Encapsulation, private members, getters and setters
33	Inheritance, super, overriding and polymorphism
34	Abstract classes, interfaces and contracts
35	Mixins, composition and reusable behavior

36	Advanced constructors, object equality and OOP design




// 1.  Classes, Objects, Fields, Methods and Constructors
1. What is Object-Oriented Programming?
Object-Oriented Programming (OOP) is a programming approach that organizes software around objects containing data and behavior.



class Student{ // this is the class 
Fields — the data an object stores
  String name;
  int age;
  int rollNo; this is all the field  inside a class

  Product(this.name, this.age,this.rollNo); this is constructor // Constructor — sets up a new object
when yuo call this contructor in main 
Product('Laptop', 55000);

what this mean
this means the current object.
 Product(this.name, this.age,this.rollNo)

 The same initialization can be written more explicitly:
Product(String productName, double productPrice)
    : name = productName,
      price = productPrice;

The : introduces an initializer list, which sets the fields before the constructor body runs. For now, the shorter this.name form is enough.

Constructor rules:
- Its unnamed form matches the class name exactly: Product.
- It has no return type—not even void.
- You invoke it when creating an object.


Product(this.name, this.price);      // Constructor
void showDetails() { /* ... */ }    // Method



Object — an actual instance of a class

Now create two products:
void main() {
  Product laptop = Product('Laptop', 55000);
  Product mouse = Product('Mouse', 800);

  print(laptop.name); // Laptop
  print(mouse.name);  // Mouse


  Object — an actual instance of a class

Now create two products:
void main() {
  Product laptop = Product('Laptop', 55000);
  Product mouse = Product('Mouse', 800);

  print(laptop.name); // Laptop
  print(mouse.name);  // Mouse
}


    Product laptop = Product('Laptop', 55000);
    

    this is we called method because it's inside in the class
    A method is a function declared inside a class.
    void showDetails() {
  print('Product: $name');
  print('Price: ₹$price');
The method uses the fields of the object on which it was called:
laptop.showDetails(); // Uses laptop's name and price.
mouse.showDetails();  // Uses mouse's name and price.

methods also accept arugment just like our standard function

void priceInfo(int price,int quantity){
    return price * quantity;
}
}


class Student: Declares a class named Student.
String name: Declares an instance field.
int age: Declares another instance field.
void introduce(): Defines an instance method.
Student(): Creates an object using a constructor.
student.introduce(): Calls a method on that object.


class User  {
   String firstName;
   String lastName;
   int age;
   bool isLogin;


  User(this.firstName,this.lastName,this.age,this.isLogin);

  void info(){
      print(" Firstname: $firstName\n LastName: $lastName");
      print(" Age: $age");
      print(" Login: $isLogin");
}
 

}

void main(){

  List<User>  users =  [

    User("Arfat", "Kazi", 26, true),
    User("Ayaan", "Wagooh", 23, false),
  ];

 //  print(user1); // It'll show you user instance
for(final user in users){
    user.info();
    print('-------');
}

  
}


class User{
  String firstName;
  String lastName;
  int age;
  String dob;
  String gender;

  User(this.firstName,this.lastName,this.age,this.dob,this.gender);

  void info(){ // this is not function in class we called methods
    print(" FirstName: $firstName");
    print(' LastName: $lastName');
    print(' Age: $age');
    print(' Date Of Birth: $dob');
    print(" Gender: $gender");
  }

}


void main(){
   List<User> users = [
  User('Ayaan', 'Waghoo', 26, '2000-03-15', 'Male'),
  User('Sara', 'Khan', 24, '2002-07-20', 'Female'),
  User('Arfat', 'Kazi', 26, '2000-05-10', 'Male'),
  User('Aisha', 'Shaikh', 23, '2003-01-12', 'Female'),
  User('Rahul', 'Sharma', 25, '2001-09-05', 'Male'),
  User('Priya', 'Patel', 22, '2004-04-18', 'Female'),
  User('Zaid', 'Ansari', 27, '1999-08-22', 'Male'),
  User('Sana', 'Mirza', 24, '2002-06-14', 'Female'),
  User('Rohan', 'Verma', 28, '1998-02-09', 'Male'),
  User('Fatima', 'Syed', 25, '2001-10-30', 'Female'),
  ];


  for(final user in users) {
    print('--------------------------');
    print('\n');
    user.info();
    print('\n');
    print('--------------------------');

  }
}


// Example three

class Product { // Class
  String name;
  double price;
  String description;
  bool isAvailable;


 Product({ // Connstructor
  required this.name,
  required this.price,
  required this.description,
  required this.isAvailable
 });

  void detail(){ // Method
      print('--------------------');
      print('Name: $name');
      print('Price: ${price.toStringAsFixed(2)}');
      print('Description: $description');
      print('Available: $isAvailable');


  }


}


void main(){
    List<Product> products = [
      Product(
    name: 'Laptop',
    price: 55000.0,
    description: 'Laptop with 16GB RAM and 512GB SSD.',
    isAvailable: true,
  ),
  Product(
    name: 'Smartphone',
    price: 25000.0,
    description: 'Smartphone with 128GB storage.',
    isAvailable: true,
  ),
  Product(
    name: 'Headphones',
    price: 2500.0,
    description: 'Wireless headphones with a built-in microphone.',
    isAvailable: false,
  ),
  Product(
    name: 'Keyboard',
    price: 1500.0,
    description: 'Mechanical keyboard with backlit keys.',
    isAvailable: true,
  ),
  Product(
    name: 'Mouse',
    price: 800.0,
    description: 'Wireless mouse with adjustable sensitivity.',
    isAvailable: true,
  ),
  Product(
    name: 'Monitor',
    price: 12000.0,
    description: '24-inch Full HD monitor.',
    isAvailable: false,
  ),
  Product(
    name: 'Smartwatch',
    price: 4500.0,
    description: 'Smartwatch with activity and sleep tracking.',
    isAvailable: true,
  ),
  Product(
    name: 'Speaker',
    price: 3000.0,
    description: 'Portable Bluetooth speaker.',
    isAvailable: true,
  ),
  Product(
    name: 'Power Bank',
    price: 1800.0,
    description: '10000mAh power bank with fast charging.',
    isAvailable: false,
  )
    ];
   
   

    for(final product in products) {
      product.detail();
      print('-------------');
    }
}




class User{
  String name;
  bool isGuest;
  
  User(this.name) : isGuest = false;

  User.guest()
    : name = 'Guest',
      isGuest = true;


}


void main(){
 final user = User('Arfat');
 final guest = User.guest();
 print('${user.name}: ${user.isGuest}');
 print('${guest.name}: ${guest.isGuest}');


}


class Product {
  final String name;
  final int pricePaise;

  Product({
    required this.name,
    required this.pricePaise,
  
  
  }){
    if(name.trim().isEmpty){
      throw ArgumentError("Name cannot be Empty");
    }

    if(pricePaise < 0) {
      throw ArgumentError('Price cannot be negative');
    }
  }
 
  



}

void main() {
  final product  = Product(name: 'Arfat', pricePaise: 5000);
  print(product.name);
  print(product.pricePaise);


  
}




class Products{
  String name;

  Products(this.name);


}

void main(){
  final first = Products("mouse");
  final second = Products("mouse");


  print(identical(first, second));
  print(first == second);

}

class Counter {
  int value = 0;



}

void main(){
  final first = Counter();  //first and second refer to the same object.
  final second = first;

  second.value = 30;

  print(first.value);  

}


class Employee{
  static int employeeCount = 0;

  final String name;

  Employee(this.name){
    employeeCount++;
  }


}

void main(){
  Employee('arfat');
  Employee("Rahul");

  print(Employee.employeeCount);
}






class Student{
  final String firstName;
  final int rollNo;
  final int marks;

  Student({
    required this.firstName,
    required this.rollNo,
    required this.marks,
  }
  );

  bool hasPassed(){
    return marks >= 90;
  }
  void studentInfo(){
    print('------------');
    print('FirstName: $firstName');
    print('RollNo: $rollNo');
    print('Marks: $marks');
    print('Passed: ${hasPassed()}');

  }

}


void main(){
   final student1 = Student(firstName: 'arfat', rollNo: 69, marks: 98);
    student1.studentInfo();
}






class Product{ // this is class which is blueprint it's like a building
  final String name; //   // FIELDS: each object's data.
   double price;

  Product(this.name,this.price); //  // CONSTRUCTOR: initializes a new object.

  void detailInfo(){ // METHOD: displays this object's data.
    print('--------');
    print('Product Detail');
    print('Name: $name');
    print('Price: ${price.toStringAsFixed(2)}');
  }


  double calculateTotal(int quantity){ // METHOD: displays this object's data.
    return price * quantity;
  }


}


void main(){
  // final products = Product('Laptop', 2000);
  // List<Product> products = [ // // Create two separate OBJECTS using List
  //   Product('Laptop', 35000), //OBJECTS
  //   Product('Mobile', 60000), //OBJECTS
  //   Product('GPU', 147000), //OBJECTS
  // ];
 // Create two separate OBJECTS.
   Product laptop = Product('Laptop', 55000);
   Product mouse = Product('Mouse', 800);


  //  mouse.detailInfo();
  //  laptop.detailInfo();

  // for(final product in products){
  //   // product.detailInfo();
  //  print('${product.name}: ${product.calculateTotal(3)}');
  // }

  double total = mouse.calculateTotal(3);
  print("mouse total: $total");

   laptop.price = 50000;
   print('Updated laptop price: ₹${laptop.price.toStringAsFixed(2)}');

}

/* One detail from your earlier code: named constructors versus named parameters

This constructor uses named parameters:
Product({
  required this.name,
  required this.price,

  You call it like this:
Product(name: 'Laptop', price: 55000);
});*/

*/

/*   






















lesson 32  Encapsulation, Private Members, Getters and Setters


Understand encapsulation and why it matters.
Distinguish public and library-private members.
Create private fields with _.
Implement getters using get.
Implement setters using set.
Validate changes to object state.
Understand read-only, writable and computed properties.
Know when to use methods instead of setters.
Apply encapsulation to real Flutter application models.



1. What is encapsulation?
Encapsulation is the practice of designing an object's interface so its internal state and implementation details are controlled rather than freely manipulated by external code.





2. What is an invariant?
An invariant is a rule that should remain true for every valid object state.

For a bank account, examples include:
- Balance cannot be negative.
- A deposit must be positive.
- A withdrawal cannot exceed the balance.
Encapsulation helps enforce these rules in one place.


3. Public and private members
In Dart, an identifier that begins with _ is private to its library.



// class User{
//   final String name; // Public instance field
//   String _password; //// Library-private instance field


//   User({
//     required this.name,
//     required this._password,
//   })



class Student{ // // [1] CLASS DECLARATION
// [3] PUBLIC INSTANCE FIELD
  final String name;
  final int age;
  final String subject;
   // [2] PRIVATE INSTANCE FIELD

  Student({
    required this.name,
    required this.age,
    required this.subject,


  });

  void studentInfo(){
    print('--------------');
    print('Student Information');
    print('Name: $name');
    print('Age: $age');
    print('Subject: $subject');
    print('--------------');




  }
}


void main() {
  final std1 = Student(name: 'Arfat', age: 26, subject: 'English',schoolId: );
  final std2 = Student(name: 'Devansh', age: 24, subject: 'Hindi', schoolId: 'Dev@123');


  std1.studentInfo();
  std2.studentInfo();

   
}


class Student {
  // this is the  class
  //  private field
  String _name;
  //  public field
  final int rollNumber;

  // constructor

  Student(String name, this.rollNumber) : _name = name.trim() {

    // Validation
    if (_name.isEmpty) {
      throw ArgumentError("Name cannot be empty");
    }
  }






  // Getter
  String get name => _name;

  //Setter
  set name(String newName) {
    // Local variable
    final cleanedName = newName.trim();

    // Business Validation
    if (cleanedName.isEmpty) {
      throw ArgumentError('Name cannot be empty');
    }

    // PRIVATE FIELD ASSIGNMENT
    _name = newName;
  }



  // [11] INSTANCE METHOD
  void displayInfo() {
    print('Name: $name');
    print('Roll: $rollNumber');
  }
}

void main() {
  // OBJECT CREATION
  final student = Student('Arfat', 20);

  // getter access

  print(student._name);

  // setter access

  student.name = 'devansh';

  student.displayInfo();
}

Important: You call a getter without parentheses.
 dobule get pricePaise => _pricePaise
Correct:
print(product.pricePaise);



// 7. Understanding setter


class Rectangle{
  final double width;
  final double height;

  Rectangle(this.width,this.height);

  // getter
  double get area => width * height;

  //getter
  double get perimeter => 2 * (width + height); 




}


void main(){
  final rectangle = Rectangle(4, 10);

  print(rectangle.area);
  print(rectangle.perimeter);

  
}



// 8. understanding getter
 A setter controls how a property is assigned.
 set properName(type value)


 
class Product{
  int _pricePaise;

  Product(this._pricePaise);

 // get setter
 int get pricePaise => _pricePaise;

 // set setter

 set pricePaise(int newPrice){
  if(pricePaise < 0){
    throw ArgumentError("Price cannot be negative");
  }

  _pricePaise = newPrice;
 }

}

void main(){
  final product = Product(15999);
  product.pricePaise = 45000;

  print(product.pricePaise);
}


// 9. What is a backing field?

// 1.A backing field is a field used internally to store the state exposed through a property.
int _pricePaise; //Here _pricePaise is the backing field.


// This is the public getter.
int get pricePaise => _pricePaise;


// This is the public setter.
set pricePaise(int value) {
  _pricePaise = value;
}

The naming distinction matters:
- _pricePaise — internal field.
- pricePaise — public property.

10. Avoid accidental recursion
This setter is incorrect:
set pricePaise(int value) {
  pricePaise = value;
}

The assignment invokes the same setter again, causing recursion until execution fails.

Correct:
set pricePaise(int value) {
  _pricePaise = value;
}

The backing field avoids calling the setter recursively.


class Wallet {
  int _bankBalance = 0;

  // getter
  int get bankBalance => _bankBalance;

  void deposit(int amountPaise) {
    if (amountPaise < 0) {
      throw ArgumentError("Amount cannot be negative");
    }

    _bankBalance += amountPaise;
  }
}


void main(){
  
  final  wallet = Wallet();

  wallet.deposit(50000);

  print(wallet.bankBalance);

  // wallet.bankBalance = 60000;

}


examples:

class Employee{
  int _salary;

  Employee(int salary) : _salary = salary{
    if(salary < 0){
      throw ArgumentError("Salary cannot be negative");
    }
  }

  int get salary => _salary;

  set salary(int newSalary){
    if(newSalary < 0){
      throw ArgumentError('Salary cannot be negative');
    }
    // _salary += newSalary; 
    _salary = newSalary;
  }

  void salaryInfo(){
    print("Monthly salary: \₹$salary");
  }
}


void main(){
  final employee = Employee(15000);

  employee.salary = 70000;
  employee.salaryInfo();

}





class Bank{
  // show balance
  // deposit
  // withdrawal

  int _balance;

  Bank(int balance) : _balance  = balance{
    if(balance < 0){
         throw ArgumentError('Balance cannot be Negative.');
    }
  }

  int get balance => _balance;

  void updateBalance(int newBalance){
     if(newBalance < 0){
        throw ArgumentError('Balance cannot be negative');
     }
     _balance = newBalance;


    
  }
   void displayBalance(){
    print("Balance Amount: $balance");
  }

  
}


void main(){
  final bank  = Bank(50000);

  bank.displayBalance();
  bank._balance = 70000;
  bank.displayBalance();

 


}






















class Student{
  String _name;
  int _marks;

   
   Student({
    required String name,
    required int marks,
   }) : _name = name.trim(),
        _marks = marks {
          if(_name.isEmpty){
            throw ArgumentError('Name cannot be empty');
          }

          if(_marks < 0 || _marks > 100){
            throw RangeError.range(_marks, 0, 100,'marks');
          }
        }


        // getter

        String get name => _name;

        set name(String value){
          final cleanedValue = value.trim();

          if(cleanedValue.isEmpty){
              throw ArgumentError('Name cannot be empty');
          }

          _name = cleanedValue;
        }

        //getter 
        int get marks => _marks;

        set marks(int value){
          if(value < 0 || value > 100){
            throw RangeError.range(value, 0, 100,'mark');
          }
          _marks = value;
        }


        bool get hasPassed => _marks >= 40;  //hasPassed is a computed getter. It derives its value from _marks every time it is read


        void displayReport(){
          print('--------------------');
          print("Student: $name");
          print("Marks: $marks");
          print("Passed: $hasPassed");
          print('-------------------');
          
        }

}


void main(){
  final student1 = Student(name: 'Arfat', marks: 26);
  final student2 = Student(name: 'Devansh', marks: 90);


  student1.displayReport();
  student2.displayReport();

}



Dart library privacy — The detail many beginners miss
The underscore _ does not provide class-level privacy.

To demonstrate the real behavior, create two Dart files.

encapsulation_lab/

lib/bank_account.dart

bin/main.dart



Special example — Mutable collection exposure
Consider:
class Cart {
  final List<String> _items = [];

  List<String> get items => _items;
}


Even though _items is private, the getter exposes the same mutable list. Another library can obtain the list and modify it:
cart.items.add('Unexpected item');


A safer approach is:
class Cart {
  final List<String> _items = [];

  List<String> get items => List.unmodifiable(_items);

  void addItem(String item) {
    if (item.trim().isEmpty) {
      throw ArgumentError('Item cannot be empty');
    }

    _items.add(item);
  }
}


Now callers cannot change the internal collection through items.

*/

/* 

Lesson 32: Inheritance, extends, super, Method Overriding and Polymorphism.import

Understand inheritance and is-a relationships.
Distinguish a superclass from a subclass.
Use extends correctly.
Understand inherited fields and methods.
Initialize a superclass using super.
Override methods with @override.
Understand runtime polymorphism and dynamic dispatch.
Apply method-signature compatibility rules.
Recognize when inheritance is inappropriate.
Build an extensible employee payroll system.


1. What is inheritance?
Inheritance lets a class reuse and specialize behavior defined by another class.

Imagine you are building a vehicle-management application.

Different vehicles share common characteristics:
- A car has a name and can start.
- A bike has a name and can start.
- A truck has a name and can start.
Instead of repeating all the common functionality, you can place it inside a Vehicle class.

Then Car, Bike and Truck can extend it.



// [1] PARENT CLASS / SUPERCLASS

class Animal{
   // [2] INSTANCE METHOD
  void eat(){
    print('Animal is eating');
  }
}

// [3] CHILD CLASS / SUBCLASS
class Dog extends Animal{
    // [4] CHILD-SPECIFIC METHOD
  void bark(){
    print('Dog is barking');
  }
}


// [5] PROGRAM ENTRY POINT
void main(){
    // [6] OBJECT CREATION
  final dog = Dog();
    // [7] INHERITED METHOD CALL
  dog.eat();


  // [8] CHILD METHOD CALL
  dog.bark();

}

// The Dog class does not define eat().


// PARENT CLASS

class Employee {
  // PUBLIC INSTANCE FIELDS

  final String name;
  final int employeeId;

  // PARENT CONSTRUCTOR

  Employee(this.name, this.employeeId);

  // PARENT INSTANCE METHOD
  void displayInfo() {
    print('Name: $name');
    print('ID: $employeeId');
  }
}

// CHILD CLASS

class Developer extends Employee {
  // CHILD-SPECIFIC FIELD

  final String programmingLanguage;

  // CHILD CONSTRUCTOR

  Developer(String name, int employeeId, this.programmingLanguage)
    : super(name, employeeId);

  // Notice:
  // class Developer extends Employee

  // This means Developer is a subtype of Employee.

  /*
5. Understanding super
super lets a subclass access members or constructors from its superclass.

There are two important uses.

Calling a superclass constructor
Developer(String name, int id) : super(name, id);


Calling a superclass method from an override
@override
void displayInfo() {
  super.displayInfo();
  print('Additional developer information');
}

The word super does not create a separate parent object. It provides access to the superclass implementation as part of the current object.

 */

  void writeCode() {
    print("$name is coding in $programmingLanguage.");
  }
}

void main() {
  final developer = Developer('Arfat', 115, 'Python');
  // print(developer);
  developer.displayInfo();
  developer.writeCode();
}


class Employee{
  final String name;

  Employee(this.name);
}


class Developer extends Employee{
  final String language;

  Developer(super.name,this.language);

  // void displayInfo(){
  //   print('Name: $name');
  //   print('Language: $language');

  // }

}


void main(){
  final developer = Developer('Arfat', 'Javascript');

  print(developer.name);
  print(developer.language);
  // print(developer);
}
*/

/*Dart Mastery — Phase 6, Lesson 33
Lesson 33 · Started
Inheritance, extends, super, Method Overriding and Polymorphism
Understand inheritance and is-a relationships.
Distinguish a superclass from a subclass.
Use extends correctly.
Understand inherited fields and methods.
Initialize a superclass using super.-
Override methods with @override.
Understand runtime polymorphism and dynamic dispatch.
Apply method-signature compatibility rules.
Recognize when inheritance is inappropriate.
Build an extensible employee payroll system.


class Vehicle {
  final String model;
  final String number;
  String licenseID;

  Vehicle({required this.model, required this.number, required this.licenseID});

  void vehicleInfo() {
    print('----------------------');
    print('Model: $model');
    print('Vehicle number: $number');
    print('License ID: $licenseID');
  }
}

class Bike extends Vehicle {
  int tyreModel;
  String exhaust;

  Bike({
    required super.model,
    required super.number,
    required super.licenseID,
    required this.tyreModel,
    required this.exhaust,
  });

  
  @override
  void vehicleInfo() {
    super.vehicleInfo();
    print('Tyre model: $tyreModel');
    print('Exhaust: $exhaust');
    print('----------------------');

  }
}

void main() {
  final vehicles = <Vehicle>[
    Vehicle(model: 'Honda City', number: 'MH01AB1234', licenseID: 'L001'),
    Bike(
      model: 'Yamaha R15',
      number: 'MH03EF9012',
      licenseID: 'L003',
      tyreModel: 101,
      exhaust: 'Stock',
    ),
  ];

  for (final vehicle in vehicles) {
    vehicle.vehicleInfo();
    
  }
}


// [1] PARENT CLASS / SUPERCLASS


class Animal{

  // [2] INSTANCE METHOD
  void eat() {
    print('Animal is eating');
  }

}


class Cat extends Animal{
  void sound(){
    print("Meow Meow");
  }
}


class Dog extends Animal{
  void bark(){
    print('Dog is barking!');
  }
}


void main(){

  // obejct creation

    final dog = Dog();
    final cat = Cat();

  //  INHERITED METHOD CALL

    dog.eat();

    dog.bark();

    cat.eat();
    cat.sound();

}








class Employee{
  String name;
  String employeeId;

  Employee({
    required this.name,
    required this.employeeId,
  });


  void displayInfo(){
    print('Name: $name');
    print('ID: $employeeId');
  }
}

// SubClass
class Developer extends Employee{
  String programmingLanguage;

  Developer({
    required super.name,
    required super.employeeId,
    required this.programmingLanguage,

  });
   
   
   void writeCode() {
    super.displayInfo();
    print('$name is coding in $programmingLanguage');
  }
}


void main(){
  // final employees = <Employee>[
  //     Developer(name: 'Arfat', employeeId: 'H2-1101', programmingLanguage: 'Python'),
  // ];

  final developer = Developer(name: 'Arfat', employeeId: 'H2-1101', programmingLanguage: 'Python');

  // developer.displayInfo();
  developer.writeCode();





  // SuperClass

class Vehicle {
  final String model;
  final String number;
  String licenseID;

  Vehicle({required this.model, required this.number, required this.licenseID});

  void vehicleInfo() {
    print('----------------------');
    print('Model: $model');
    print('Vehicle number: $number');
    print('License ID: $licenseID');
  }
}

class Bike extends Vehicle {
  int tyreModel;
  String exhaust;

  Bike({
    required super.model,
    required super.number,
    required super.licenseID,
    required this.tyreModel,
    required this.exhaust,
  });

  @override
  void vehicleInfo() {
    print('Bike Model: $model');
  }

  void bikeInfo() {
    super.vehicleInfo();
    print('Tyre model: $tyreModel');
    print('Exhaust: $exhaust');
    print('----------------------');
  }
}

void main() {
  // final vehicles = <Vehicle>[
  //   Vehicle(model: 'Honda City', number: 'MH01AB1234', licenseID: 'L001'),
  //   Bike(
  //     model: 'Yamaha R15',
  //     number: 'MH03EF9012',
  //     licenseID: 'L003',
  //     tyreModel: 101,
  //     exhaust: 'Stock',
  //   ),
  // ];

  // for (final vehicle in vehicles) {
  //   vehicle.vehicleInfo();

  // }


  final car = Vehicle(model: 'Honda City', number: 'MH01AB1234', licenseID: 'L001');

  final bike = Bike(
    model: 'Yamaha R15',
    number: 'MH03EF9012',
    licenseID: 'L003',
    tyreModel: 101,
    exhaust: 'Stock',
  );


  bike.bikeInfo();
  car.vehicleInfo();
}

   // PARENT CLASS
class Animal {
  void makeSound() {
    print('Some animal sound');
  }
}

// CHILD CLASS 1
class Dog extends Animal {
  @override
  void makeSound() {
    print('Woof!');
  }
}

// CHILD CLASS 2
class Cat extends Animal {
  @override
  void makeSound() {
    print('Meow!');
  }
}


void main(){
  Animal first = Dog();
  Animal second = Cat();

  first.makeSound();
  second.makeSound();


  /*- Animal is the static type of first.
- Dog() creates the actual object.
- Dog is the runtime type.
- first.makeSound() invokes the overridden Dog implementation.
This is runtime polymorphism, also called dynamic method dispatch.










class Notification{
  void send() {
    print('Sending  notification');
  }
}


class SmsNotification extends Notification{
  @override
  void send(){
    print('Sending SMS');
  }
  
}


class EmailNotification extends Notification{
  @override
  void send(){
    print('Sending email ');
  }
}




void main(){
   // LIST WITH A COMMON STATIC ELEMENT TYPE
  final List<Notification> notifications = [
    EmailNotification(),
    SmsNotification(),
  ];


  for(final notification in notifications ){
    notification.send();
  }
}

*/
}


}





// class Employee{
//   String get role => 'Employee';
// }


// class Developer extends Employee{
//   @override 
//   String get role => 'Software Engineer';
// }


// void main(){
//   Employee employee  = Developer();
//   print(employee.role);
// }
*/


