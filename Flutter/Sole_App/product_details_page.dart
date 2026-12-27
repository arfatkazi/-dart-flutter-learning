import 'package:flutter/material.dart';
import 'package:shop_app/global_variables.dart';
import 'package:shop_app/cart_page.dart';

class ProductDetail extends StatefulWidget {
  final Map<String, dynamic> product;

  const ProductDetail({super.key, required this.product});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  int? selectedSize;

  int quantity = 1;

  void addToCart() {
    if (selectedSize == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select your shoe size'),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    final index = cart.indexWhere(
      (item) =>
          item['id'] == widget.product['id'] && item['size'] == selectedSize,
    );

    if (index == -1) {
      cart.add({...widget.product, 'size': selectedSize, 'quantity': quantity});
    } else {
      cart[index]['quantity'] += quantity;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Added to your shopping cart'),

        behavior: SnackBarBehavior.floating,

        action: SnackBarAction(
          label: 'View Cart',
          textColor: primaryColor,

          onPressed: () {
            if (!mounted) return;

            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartPage()),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    final sizes = List<int>.from(product['sizes']);

    final double price = (product['price'] as num).toDouble();

    final isFavorite = favorites.contains(product['id']);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,

        title: const Text(
          'Product Details',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
        ),

        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                if (isFavorite) {
                  favorites.remove(product['id']);
                } else {
                  favorites.add(product['id']);
                }
              });
            },

            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,

              color: isFavorite ? Colors.red : Colors.black,
            ),
          ),

          const SizedBox(width: 12),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Product Image
            Container(
              width: double.infinity,
              height: 290,

              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                color: product['color'],

                borderRadius: BorderRadius.circular(30),
              ),

              child: Hero(
                tag: product['id'],

                child: Transform.rotate(
                  angle: -0.15,

                  child: Image.asset(product['imageUrl'], fit: BoxFit.contain),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Brand and Rating
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Text(
                  product['company'],

                  style: const TextStyle(
                    fontSize: 17,
                    color: Colors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: primaryColor),

                    const SizedBox(width: 5),

                    Text(
                      '${product['rating']} / 5',

                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              product['title'],

              style: const TextStyle(fontSize: 29, fontWeight: FontWeight.w800),
            ),

            const SizedBox(height: 8),

            Text(
              '₹${price.toStringAsFixed(2)}',

              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 25),

            // Size Selection
            const Text(
              'Select Size (UK)',

              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),

            const SizedBox(height: 15),

            Wrap(
              spacing: 12,
              runSpacing: 12,

              children: sizes.map((size) {
                final isSelected = selectedSize == size;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedSize = size;
                    });
                  },

                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),

                    width: 55,
                    height: 55,

                    alignment: Alignment.center,

                    decoration: BoxDecoration(
                      color: isSelected ? primaryColor : backgroundColor,

                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: Text(
                      '$size',

                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 28),

            // Quantity
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                const Text(
                  'Quantity',

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                Container(
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Row(
                    children: [
                      IconButton(
                        onPressed: quantity > 1
                            ? () {
                                setState(() {
                                  quantity--;
                                });
                              }
                            : null,

                        icon: const Icon(Icons.remove),
                      ),

                      Text(
                        '$quantity',

                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          setState(() {
                            quantity++;
                          });
                        },

                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Divider(),

            const SizedBox(height: 15),

            const Text(
              'Description',

              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              product['description'],

              style: const TextStyle(
                fontFamily: 'Lato',
                fontSize: 16,
                color: Colors.black54,
                height: 1.7,
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),

      // Add to Cart Section
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      'Total Price',
                      style: TextStyle(color: Colors.grey),
                    ),

                    FittedBox(
                      fit: BoxFit.scaleDown,

                      child: Text(
                        '₹${(price * quantity).toStringAsFixed(2)}',

                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                flex: 2,

                child: ElevatedButton.icon(
                  onPressed: addToCart,

                  icon: const Icon(Icons.shopping_bag_outlined),

                  label: const Text(
                    'Add to Cart',

                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.black,
                    minimumSize: const Size(0, 60),
                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
