/*
    Synchronous Programme
    void main(){
      print('1. Withdraw');
      print('2. Bank Balance');
      print('3. Withdraw');
      
      
    }


    // Asynchronous programme
// how this programme executed I'll mark the order
Future<void> loadProduct() async {
  print('Loading product....'); // 3 and then this will print

  await Future.delayed(const Duration(seconds: 2)); // after 2 second

  print('Product Loaded!'); // 4 after 2 second finish it'll finish
}

Future<void> main() async {
  print('App Started.....'); // 1

  await loadProduct(); // 2 Function will run

  print('Display screen'); //5 last this will print
}


// what is Future<T> 
// Future<T> represents a computation whose result may become available later
// Future - completed with value or completed with failure

// Future<void>
// Future<int>
// Future<String>
// Future <List<String>>
// Future<double>

// what is event loop

 the event loop coordinates the execution of scheduled asynchronous work within a dart isolate

 
 visualizing Event loop processing

 1.   Currently Executing synchronous code
     run until it finishes or suspends

 2.  Microtask Queue
    Drain shceduled microtask 

3. Event queue 
   process an eligible event such as timer callback

  Continue processing pending microtask and events as they become available.

  microtask = scheduleMicrotask(); intended for work that should run before the next event

  Event queue = Time.run() handles scheduled events such as timers and other asynchronous notifications

  import 'dart:async';

void main() {
  print('A');

  scheduleMicrotask(() {
    print('B');
  });

  Timer.run(() {
    print('C');
  });

  print('D');
}

import 'dart:async';

void main() {
  print('1. Start'); // 1

  Timer.run(() {
    print('2. Timer A '); //5
  });

  scheduleMicrotask(() {
    print('3. Microtask B'); //3
  });

  scheduleMicrotask(() {
    print('4. Microtask C'); //4
  });

  print('5. finsished'); //2
}


// async and await basics
 async keyword

 Future<String> getUsername() async {
  return 'rahul';
}

Future<void> main() async {
  final name = await getUsername();
  print(name);
}


// if we can't use await then it gives me future Instance of '_Future<String>'

Future<String> getUsername() async {
  return 'Arfat';
}

Future<void> main() async {
  final name = getUsername();
  print(name);
}

// predict the output 

Future<void> downloadProduct() async {
  print('Downloading product....'); //2

  await Future.delayed(const Duration(seconds: 2));

  print('Download complete'); //4
}

Future<void> main() async {
  print('App started'); //1
  final download = downloadProduct();
  print('preparing screen'); //3
  await download;

  print('Showing product'); //5
}

import 'dart:async';

// Build  a loading simulator
Future<List<String>> fetchProduct() async {
  print('Fetching product'); //3
  await Future.delayed(const Duration(seconds: 2));
  return ['Mouse', 'Keyboard', 'Headset']; //4
}

Future<void> main() async {
  try {
    print('App started'); //1

    final productFetch = fetchProduct(); //2
    scheduleMicrotask(() {
      print('Preparing product screen.....');
    });
    final product = await productFetch;
    print(product);
    Timer.run(() {
      print('Application Finished.'); //5
    });
  } catch (error) {
    print('Rejected: $error');
  }
}
*/
