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













*/
