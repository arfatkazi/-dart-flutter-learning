import 'package:flutter/material.dart';
import 'package:shop_app/global_variables.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // Calculate subtotal
  double get subtotal {
    return cart.fold<double>(
      0,
      (total, item) =>
          total + (item['price'] as num).toDouble() * (item['quantity'] as int),
    );
  }

  // Delivery charges
  double get delivery {
    if (cart.isEmpty || subtotal >= 3000) {
      return 0;
    }

    return 99;
  }

  double get total => subtotal + delivery;

  // Demo Checkout
  void checkout() {
    showDialog(
      context: context,

      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Confirm Demo Order'),

          content: Text(
            'Total: ₹${total.toStringAsFixed(2)}\n\n'
            'This is a demo checkout. No payment will be taken.',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },

              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.black),
              ),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                setState(() {
                  cart.clear();
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Demo order completed!')),
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.black,
              ),

              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,

        title: const Text(
          'My Cart',

          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),

      body: cart.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  const Icon(
                    Icons.shopping_bag_outlined,
                    size: 100,
                    color: Colors.grey,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Your cart is empty',

                    style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Discover your next favorite pair.',
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 25),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.black,
                    ),

                    child: const Text('Continue Shopping'),
                  ),
                ],
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(20),

              children: [
                // Free Delivery Banner
                Container(
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF5D6),

                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        subtotal >= 3000
                            ? 'You unlocked free delivery!'
                            : 'Add ₹${(3000 - subtotal).toStringAsFixed(0)} for free delivery.',

                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),

                      const SizedBox(height: 12),

                      LinearProgressIndicator(
                        value: (subtotal / 3000).clamp(0.0, 1.0).toDouble(),

                        color: primaryColor,
                        backgroundColor: Colors.white,
                        minHeight: 7,

                        borderRadius: BorderRadius.circular(10),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Shopping Cart Products
                ...List.generate(cart.length, (index) {
                  final item = cart[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),

                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: backgroundColor,

                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Row(
                      children: [
                        Container(
                          width: 90,
                          height: 95,

                          padding: const EdgeInsets.all(8),

                          decoration: BoxDecoration(
                            color: item['color'],

                            borderRadius: BorderRadius.circular(16),
                          ),

                          child: Image.asset(
                            item['imageUrl'],
                            fit: BoxFit.contain,
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(
                                item['title'],

                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                'Size: UK ${item['size']}',

                                style: const TextStyle(color: Colors.grey),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                '₹${(item['price'] * item['quantity']).toStringAsFixed(2)}',

                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),

                              Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,

                                children: [
                                  IconButton(
                                    onPressed: item['quantity'] > 1
                                        ? () {
                                            setState(() {
                                              item['quantity']--;
                                            });
                                          }
                                        : null,

                                    icon: const Icon(
                                      Icons.remove_circle_outline,
                                    ),
                                  ),

                                  Text(
                                    '${item['quantity']}',

                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        item['quantity']++;
                                      });
                                    },

                                    icon: const Icon(Icons.add_circle_outline),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        IconButton(
                          onPressed: () {
                            setState(() {
                              cart.removeAt(index);
                            });
                          },

                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 15),

                const Text(
                  'Order Summary',

                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                buildPriceRow('Subtotal', '₹${subtotal.toStringAsFixed(2)}'),

                const SizedBox(height: 15),

                buildPriceRow('Delivery', delivery == 0 ? 'FREE' : '₹99.00'),

                const SizedBox(height: 15),

                const Divider(),

                const SizedBox(height: 15),

                buildPriceRow(
                  'Total',
                  '₹${total.toStringAsFixed(2)}',
                  isTotal: true,
                ),
              ],
            ),

      bottomNavigationBar: cart.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: ElevatedButton(
                  onPressed: checkout,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.black,

                    minimumSize: const Size(double.infinity, 60),

                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),

                  child: Text(
                    'Checkout • ₹${total.toStringAsFixed(2)}',

                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  // Reusable Price Row
  Widget buildPriceRow(String title, String amount, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        Text(
          title,

          style: TextStyle(
            fontSize: isTotal ? 20 : 16,

            fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
          ),
        ),

        Text(
          amount,

          style: TextStyle(
            fontSize: isTotal ? 20 : 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
