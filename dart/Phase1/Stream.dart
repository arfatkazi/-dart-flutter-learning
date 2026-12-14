/*
What is a Stream?
A Stream is a sequence of asynchronous events that become available over time
Streams are particularly important for Flutter applications that receive continuously changing information, 
such as live chat messages, GPS locations, notifications, progress updates and database changes.
Stream Fundamentals, async*, yield and await for

1. Future versus Stream
Future

One eventual result or error

Future<String>


Stream

Zero or more events over time

Stream<String>


Feature	                      Future	                            Stream
Number of data values	      One eventual result	             Zero or more events
Return type	                   Future<T>	                       Stream<T>
Common consumption	           await	                        await for, listen()
Completion	                Value or error                	Data/error events, then done
Typical use	           Fetch user profile once	             Receive live location updates
Generator syntax	             async	                               async*


. Real-world example
Imagine a food-delivery application.

The customer places an order, and the order status changes:
1. Order Placed
   
   The restaurant receives the order.
2. Preparing Food
   
   The kitchen begins preparing it.
3. Out for Delivery
   
   The delivery agent picks up the order.
4. Delivered
   
   The final status arrives.

Instead of fetching the status once with a Future, a Stream can deliver each new status as it becomes available.


// Creating a Stream using Stream.fromIterable()

void main() async {
  final numbers = Stream<int>.fromIterable([101, 102, 104, 69]);

  await for(final number in numbers){
    print('numbers : $number');

  }

  print('Stream completed');
}




Stream<int> means every data event has type int.

Stream.fromIterable() creates a Stream from an existing collection.

await for waits for data events and processes them one by one until the Stream closes.

This example does not add time delays between numbers. It simply introduces Stream consumption.

void main() async {
  final numbers = Stream<int>.fromIterable([101, 102, 107, 69]);


  await for(final number in numbers){
    print('Number: $number');
  }

  print('Stream completed');
}




 for loop vs await for


Regular loop:
 for (final item in products) {
  print(item);
}


Asynchronous Stream loop:

await for(final item in products){
print('Item: $item);

The first receives elements from an Iterable.

The second receives asynchronous events from a Stream.

await for must be used in an asynchronous function


What is async*?
In Phase 8, you used async to create functions that return Futures.

Now you'll use async*, which defines an asynchronous generator that produces a Stream.


Stream<int> generateNumbers() async*{
   yield 10;
   yield 20;
   yield 30;
   yield 40;


}

Future<void> main() async{
  await for(final number in generateNumbers()){
    print('Recieved: $number');
  }
}



// Streams with Time Delays

Stream<int> countNumbers() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(const Duration(seconds: 2));

    yield i;
  }
}

Future<void> main() async {
  try {
    print('Counting started');
    await for (final count in countNumbers()) {
      print('Count: $count');
    }

    print('Count finished');
  } catch (error) {
    print('Rejected: $error');
  }
}


Counting started
Count: 1
Count: 2
Count: 3
Count: 4
Count: 5
Counting completed


//Understanding yield and yield*

// Stream<String> products() async*{
//   yield 'mouse';
//   yield 'Keyboard';


// }



//Understanding yield and yield*


Stream<int> firstNumber() async*{
   yield 1;
   yield 2;
}


Stream<int> allNumbers() async*{
   yield*  firstNumber();

   yield 3;
   yield 4;
}



Future<void> main() async{
  await for(final number in allNumbers()){
    print('Number: $number');
  }
}


//  Listening with .listen()


// Another approach is .listen(), which registers callbacks that receive data events as they arrive.

import 'dart:async';



Stream<String> orderUpdates() async*{
  yield 'Order placed';

  await Future.delayed(
    const Duration(seconds: 1),
  );

  yield 'Preparing Food';

  await Future.delayed(
    const Duration(seconds: 2),
  );

  yield 'Out for deleivery';
}


Future<void> main() async{
  final completed = Completer<void>();

  orderUpdates().listen(
    (status) {
      print('Status: $status');
    },

    onError: (Object error) {
      print('Error: $error');
    },

    onDone: () {
      print('No more update');
      completed.complete();
    },

    
  );

  await completed.future;
}

The .listen() method returns a StreamSubscription<T>, which provides control over the subscription, 
including pausing, resuming and cancelling it.


//Streams and Error Handling


Stream<int> generateNumber() async* {
  yield 1;
  yield 2;

  throw StateError('Stream failed');
}

Future<void> main() async {
  try {
    await for (final number in generateNumber()) {
      print('Number: $number');
    }
  } on StateError catch (error) {
    print('Error: ${error.message}');
  }
}








What happened?
The generator emitted two values, then threw an exception.

That exception became an error event from the Stream.

The await for loop received the error and threw it to the surrounding try-catch, terminating that loop.

Important: Not every Stream automatically closes after an error. 
Some Streams can emit additional data after an error, 
depending on their implementation and how they're consumed








Flutter Connection
11. Where are Streams used in Flutter?
Streams are especially useful for interfaces that respond to changing information.

For example, a Flutter app can subscribe to:
- Chat messages arriving from a server.
- Live location updates.
- A database query that emits changes.
- User authentication state changes.
- Download-progress events.
- Order-status updates.
Flutter provides StreamBuilder<T> for rebuilding a portion of the widget tree in response to Stream snapshots.
StreamBuilder<String>(
  stream: orderStatusStream,
  builder: (context, snapshot) {
    if (snapshot.hasError) {
      return const Text('Unable to load order status');
    }

    if (!snapshot.hasData) {
      return const CircularProgressIndicator();
    }

    return Text('Status: ${snapshot.data}');
  },
)

// challenge
Stream<String> trackOrder() async* {
  final statuses = [
    'Order Placed',
    'Order Confirmed',
    'Preparing Food',
    'Out for Delivery',
    'Delivered',
  ];

  for (final status in statuses) {
    
    await Future.delayed(
      const Duration(milliseconds: 300),
    );

    // TODO 2: Emit status using yield.
    yield status;
  }
}

Future<void> main() async {
  int totalUpdates = 0;

  print('Order tracking started');

    await for(final order in trackOrder()){
      print('Order: $order');
      totalUpdates++;

      if (order == 'Delivered') {
      print(
        'Your order has been delivered successfully!',
      );
    }

    }





  print('Total Updates: $totalUpdates');
}






import 'dart:async';

Stream<String> productUpdates() async*{
  yield 'Mouse';

  await Future.delayed(
       const Duration(milliseconds: 300),
  );


  yield 'Keyboard';

  await Future.delayed(
       const Duration(milliseconds: 300),
  );


  yield 'Gaming Headset';
}


Future<void> main() async{
  final subscription = productUpdates().listen(
    (product) {
         print('Product: $product');
    },

    
  ); 

  await subscription.asFuture<void>();
  print('All product recieved');
}

/* 

- productUpdates() creates a Stream.
- .listen() starts listening to its events.
- The callback receives each product.
- subscription.asFuture<void>() lets main() await successful completion of the Stream.
We use asFuture() only for this simple demonstration. It replaces the subscription's
 onDone and onError handlers with Future-completion handling, 
 so don't combine it casually with those callbacks.

 */

/////////////////////////////////////////////
Stream tansformation 
/*
  what is stream Transformation
  A stream transformation takes an existing stream and 
  created another stream whose events have been modified


  example in food deleivery application  we got duplicate status
  order placed 
  order placed
  preparing food
  preparing food
  out for delivery
  deleivered

  these all are duplicates statuses
  ui need only meaningful changes 


      Raw stream
       incoming events, including duplicates
             |
      Filter with where()
             |
      Remove repeated events  with distinct()
             |
      format with map()
             |
     Flutter UI or another consumer
        recieves processed events


        Future<void> main() async {
  final numbers = Stream<int>.fromIterable([1, 2, 3, 4, 69, 87, 32]);
  final squares = numbers.map((number) {
    return number * number;
  });

  print(squares);
  await for (final square in squares) {
    print('Squares: $square');
  }
}

Future<void> main() async {
  final prices = Stream<int>.fromIterable([299, 1500, 4300]);
  final result = prices.map<String>((price) => '$price');

  print(result);

  await for (final price in result) {
    print('Price: $price');
  }
}

//  where() operator - filter incoming data events based on a condition.

Future<void> main() async {
  final stockLevels = Stream<int>.fromIterable([5, 0, 3, 0, 10]);

  final availableStocks = stockLevels.where((stock) => stock > 0);
  await for (final stock in availableStocks) {
    print('Available Stock: $stock');
  }
}

*/
// take and skip

// Future<void> main() async {
/* take operator
  final notification = Stream<String>.fromIterable([
    'Order confirmed',
    'Order placed',
    'Order recieved',
    'Order Deleivered',
  ]);

  // final firstThree = notification.take(3);

  // await for (final notify in firstThree) {
  //   print('Notification: $notify');
  // }

    // skip operator

  final productId = Stream<int>.fromIterable([101, 102, 103, 104, 105]);
  final product = productId.skip(2);

  await for (final id in product) {
    print('ID: $id');
  }
  ;
}

Future<void> main() async {
  final statuses = Stream<String>.fromIterable([
    'Order placed',
    'Order placed',
    'Order confirmed',
    'Order delievered',
    'Order delievered',
    'Order rating',
  ]);

  final uniqueStatus = statuses.distinct();
  await for (final status in uniqueStatus) {
    print('Status: $status');
  }
}
Future<void> main() async {
  final updates = Stream<String>.fromIterable([
    'Connected',
    'Order Placed',
    'Order Placed',
    'Hearbeat',
    'Preparing food',
    'Preparing food',
    'Out for delievery',
  ]);
  final processed = updates
      .where((event) => event != 'Connected')
      .where((event) => event != 'Hearbeat')
      .distinct()
      .map((event) => event.toUpperCase());

  print(processed);

  await for (final event in processed) {
    print('Status: $event');
  }
}
// this is called stream transformation pipeline


///////// takewhile() and skipwhile()

// takeWhile() and skipWhile()

Future<void> main() async {
  final numbers = Stream<int>.fromIterable([
    2,
    4,
    6,
    8,
    22,
    9,
    11,
    23,
    24,
    26,
    37,
    39,
    45,
  ]);

  // final even = numbers.takeWhile((number) => number.isEven);
  final even = numbers.skipWhile((number) => number.isEven);

  print(even);
  await for (final number in even) {
    print('Even: $number');
  }
}

// once the value 22 print  the condition will fail because after the 22 number is odd

Future<String> fetchProductNames(int id) async {
  await Future.delayed(const Duration(seconds: 1));

  return 'Product: $id';
}

Future<void> main() async {
  final productIds = Stream<int>.fromIterable([101, 203, 102, 103, 111]);

  final productNames = productIds.asyncMap((id) => fetchProductNames(id));

  print(productNames);

  await for (final id in productNames) {
    print('Id: $id');
  }
}

  */


*/


