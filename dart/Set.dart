/* 
  Sets and uniqueness

1. what is set?
A set is a collection that contains unique elements.
unlike a List a Set does not allow duplicate elements.

List :
1. duplicates allowed


Set:
1. set does not allow duplicates only unique values.


*/

void main() {
  final products = <String>{'mouse', 'keyboard', 'computer', 'mouse', 'PS5'};

  print(products);

  //A. Explicitly typed set
  Set<String> name = {'rahul', 'Arfat', 'Raj', 'diva'};
  Set<int> ids = {101, 643, 234};

  print(name);
  print(ids);

  // B. Type inferance

  final cities = {'Mumbai', 'Pune', 'Bangalore', 'Hyderabad'};

  print(cities);

  // C. Empty Set

  final prices = <String>{}; //this create empty set
  // final products = {}; be careful this create empty map not an empty set


  
  // D. set from the list
  final numbers = [10, 34, 25, 50, 30, 25, 66, 89, 100, 66, 450, 505, 230, 505];
  final uniqueNumber = numbers.toSet();
  print(uniqueNumber);

  // E. immutable set
  const categories = <String>{
     'Electronics',
     'clothing',
     'Books',
  };
// const set cannot be modified
} 

*/
