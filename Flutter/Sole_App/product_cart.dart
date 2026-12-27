import 'package:flutter/material.dart';
import 'package:shop_app/global_variables.dart';

class ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;

  final bool isFavorite;

  final VoidCallback onFavorite;

  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.isFavorite,
    required this.onFavorite,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,

      borderRadius: BorderRadius.circular(22),

      elevation: 3,

      shadowColor: Colors.black12,

      clipBehavior: Clip.antiAlias,

      child: InkWell(
        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.all(10),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // Image Section
              Expanded(
                child: Container(
                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: product['color'],

                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Stack(
                    children: [
                      // Product Image
                      Positioned.fill(
                        child: Padding(
                          padding: const EdgeInsets.all(10),

                          child: Hero(
                            tag: product['id'],

                            child: Transform.rotate(
                              angle: -0.20,

                              child: Image.asset(
                                product['imageUrl'],
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Favorite Icon
                      Positioned(
                        right: 4,
                        top: 4,

                        child: IconButton(
                          onPressed: onFavorite,

                          style: IconButton.styleFrom(
                            backgroundColor: Colors.white,
                          ),

                          icon: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),

                            child: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,

                              key: ValueKey(isFavorite),

                              color: isFavorite ? Colors.red : Colors.black,

                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Company and Rating
              Row(
                children: [
                  Expanded(
                    child: Text(
                      product['company'],

                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                  const Icon(Icons.star_rounded, size: 18, color: primaryColor),

                  Text(
                    '${product['rating']}',

                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 5),

              // Product Name
              Text(
                product['title'],

                maxLines: 1,
                overflow: TextOverflow.ellipsis,

                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 10),

              // Price and Button
              Row(
                children: [
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,

                      child: Text(
                        '₹${product['price'].toStringAsFixed(0)}',

                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),

                  Container(
                    height: 36,
                    width: 36,

                    decoration: BoxDecoration(
                      color: Colors.black,

                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: const Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
