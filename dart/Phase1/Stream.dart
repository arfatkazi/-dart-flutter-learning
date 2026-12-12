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


*/
