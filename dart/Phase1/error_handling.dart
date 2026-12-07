/*
void main() {
  try{
    final age = int.parse('twenty');
    print('Age: $age');

  }catch(error){
    print('Invalid age entered.');
    print('Error: $error');

  }

  print('Program continues...');

  final prices = ['1500', '299', 'invalid', '3500'];

  for (final value in prices) {
    try {
      final price = int.parse(value);
      print('valid price: ₹$price');
    } on FormatException {
      print('invalid price: $value');
    }
  }
  print('Price processing completed.');
}
*/
/*

void recharge(int amount) {
  if (amount <= 0) {
    throw ArgumentError.value(
      amount,
      'amount',
      'Recharge amount must be positive',
    );
  }
  print('Recharge successful: ₹$amount');
}

void main() {
  try {
    recharge(-100);
  } on ArgumentError catch (error) {
    print('Recharge rejected: ${error.message}');
  }
}
*/

/*
void main() {
  // try {
  //   final numbers = [10, 20, 30];

  //   final index = int.parse('5');

  //   print(numbers[index]);
  // } on FormatException {
  //   print('Invalid index format.');
  // } on RangeError {
  //   print('Index is outside the list range.');
  // } catch (error) {
  //   print('Unexpected failure: $error');
  // }

  // try {
  //   final amount = int.parse('500');
  //   print('Amount: ₹$amount');
  // } catch (error) {
  //   print('Failed: $error');
  // } finally {
  //   print('Processing finished.');
  // }
}
*/

/*

int calculateSubtotal(int price, int quantity) {
  if (price < 0) {
    throw ArgumentError('Price cannot be negative');
  }

  if (quantity <= 0) {
    throw ArgumentError('Quantity must be positive');
  }

  return price * quantity;
}


void main(){
  calculateSubtotal(3000, 3);
}

*/

/*

void calculateTotal() {
  throw StateError('Cart is empty');
}

void checkout() {
  calculateTotal();
}

void main() {
  try {
    checkout();
  } catch (error, stackTrace) {
    print('Error: $error');
    print('Stack trace:');
    print(stackTrace);
  }
}

*/

/*
void main() {
  Future<void> loadProduct() async {
    try {
      // Make an API request.
      // Parse and validate the response.
    } on FormatException {
      print('Received invalid product data.');
    } catch (error) {
      print('Unable to load products: $error');
    }
  }










 Part 3 — Quick Reference

Failure	                          Example cause	                                      Recommended approach
FormatException                    	int.parse('abc')	                                Validate or use tryParse()
ArgumentError                    	Negative quantity	                                Validate argument contracts
RangeError                    	prices[10] when list too short	                                Check valid index range
StateError                    	.first on empty list	                                Check state before operation
UnsupportedError                    	Adding to a const List	                                Use a suitable mutable collection
TypeError	Runtime                     incompatible type	                                Use strong typing and safe conversions
LateInitializationError                    	Reading an uninitialized late variable	    Ensure initialization before reading
UnimplementedError                    	Placeholder feature not implemented	            Implement the function
}

*/

// class InsufficientBalanceException implements Exception {
//   final String message;

//   const InsufficientBalanceException(this.message);

//   @override
//   String toString() =>
//       'InsufficientBalanceException: $message';
// }

// void main() {
//   try {
//     throw const InsufficientBalanceException(
//       'Not enough money to withdraw',
//     );
//   } on InsufficientBalanceException catch (error) {
//     print(error);
//   }
// }

class InsufficientBalanceException implements Exception {
  final double balance;
  final double requestedAmount;

  const InsufficientBalanceException({
    required this.balance,
    required this.requestedAmount,
  });

  @override
  String toString() {
    return 'Insufficient balance. '
        'Available: ₹$balance, '
        'Requested: ₹$requestedAmount';
  }
}

class BankAccount {
  double _balance;

  BankAccount(this._balance) {
    if (_balance <= 0) {
      throw ArgumentError('Opening balance cannot be negative');
    }
  }

  double get balance => _balance;

  void withdraw(double amount) {
    if (!amount.isFinite || amount <= 0) {
      throw ArgumentError('Withdrawal amount must be positive and finite');
    }

    if (amount > _balance) {
      throw InsufficientBalanceException(
        balance: _balance,
        requestedAmount: amount,
      );
    }

    _balance -= amount;
    print('Withdrawal successful: ₹$amount');
  }
}


void main() {
  final account = BankAccount(3000);

  try {
    account.withdraw(2000);
  } on InsufficientBalanceException catch (error) {
    print(error);
  }

  print('Remaining Balance: ₹${account.balance}');
}
