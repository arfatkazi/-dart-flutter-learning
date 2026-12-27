import 'package:flutter/material.dart';
import 'package:shop_app/global_variables.dart';
import 'package:shop_app/product_cart.dart';
import 'package:shop_app/product_details_page.dart';
import 'package:shop_app/cart_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedFilter = 'All';

  String searchQuery = '';

  int currentIndex = 0;

  final TextEditingController searchController = TextEditingController();

  // Filter products
  List<Map<String, dynamic>> get filteredProducts {
    return products.where((product) {
      final title = product['title'].toString().toLowerCase();

      final company = product['company'].toString();

      final matchesBrand = selectedFilter == 'All' || company == selectedFilter;

      final matchesSearch =
          title.contains(searchQuery.toLowerCase()) ||
          company.toLowerCase().contains(searchQuery.toLowerCase());

      final matchesFavorite =
          currentIndex == 0 || favorites.contains(product['id']);

      return matchesBrand && matchesSearch && matchesFavorite;
    }).toList();
  }

  // Cart count
  int get cartCount {
    return cart.fold<int>(
      0,
      (total, item) => total + (item['quantity'] as int),
    );
  }

  // Open product details
  Future<void> openProduct(Map<String, dynamic> product) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProductDetail(product: product)),
    );

    if (mounted) {
      setState(() {});
    }
  }

  // Open cart
  Future<void> openCart() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CartPage()),
    );

    if (mounted) {
      setState(() {});
    }
  }

  // Favorite functionality
  void toggleFavorite(String id) {
    setState(() {
      if (favorites.contains(id)) {
        favorites.remove(id);
      } else {
        favorites.add(id);
      }
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayedProducts = filteredProducts;

    return Scaffold(
      // App Bar
      appBar: AppBar(
        titleSpacing: 20,

        title: const Row(
          mainAxisSize: MainAxisSize.min,

          children: [
            Icon(Icons.bolt_rounded, size: 34, color: primaryColor),

            Text(
              'SOLE.',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                letterSpacing: -1,
              ),
            ),
          ],
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),

            child: Badge(
              isLabelVisible: cartCount > 0,

              backgroundColor: primaryColor,
              textColor: Colors.black,

              label: Text('$cartCount'),

              child: IconButton(
                onPressed: openCart,

                style: IconButton.styleFrom(backgroundColor: backgroundColor),

                icon: const Icon(Icons.shopping_bag_outlined, size: 26),
              ),
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,

          slivers: [
            // Main Heading
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 15, 20, 20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      currentIndex == 0 ? 'Discover' : 'My Favorites',

                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      currentIndex == 0
                          ? 'Find your perfect pair of shoes.'
                          : 'Your saved collection.',

                      style: const TextStyle(fontSize: 15, color: Colors.grey),
                    ),

                    const SizedBox(height: 20),

                    // Search Bar
                    TextField(
                      controller: searchController,

                      cursorColor: Colors.black,

                      onChanged: (value) {
                        setState(() {
                          searchQuery = value.trim();
                        });
                      },

                      decoration: InputDecoration(
                        hintText: 'Search shoes or brands',

                        prefixIcon: const Icon(Icons.search_rounded, size: 27),

                        suffixIcon: searchController.text.isNotEmpty
                            ? IconButton(
                                onPressed: () {
                                  searchController.clear();

                                  setState(() {
                                    searchQuery = '';
                                  });
                                },

                                icon: const Icon(Icons.close),
                              )
                            : null,

                        filled: true,
                        fillColor: backgroundColor,

                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 18,
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),

                          borderSide: BorderSide.none,
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),

                          borderSide: const BorderSide(
                            color: primaryColor,
                            width: 2,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    // Promotional Banner
                    if (currentIndex == 0 &&
                        searchQuery.isEmpty &&
                        selectedFilter == 'All')
                      buildBanner(),

                    const SizedBox(height: 25),

                    const Text(
                      'Shop by Brand',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Brand Filters
            SliverToBoxAdapter(
              child: SizedBox(
                height: 48,

                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 20),

                  scrollDirection: Axis.horizontal,

                  itemCount: filters.length,

                  separatorBuilder: (context, index) {
                    return const SizedBox(width: 12);
                  },

                  itemBuilder: (context, index) {
                    final filter = filters[index];

                    final isSelected = selectedFilter == filter;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedFilter = filter;
                        });
                      },

                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),

                        alignment: Alignment.center,

                        padding: const EdgeInsets.symmetric(horizontal: 25),

                        decoration: BoxDecoration(
                          color: isSelected ? darkColor : backgroundColor,

                          borderRadius: BorderRadius.circular(30),
                        ),

                        child: Text(
                          filter,

                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,

                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Collection Heading
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 25, 20, 15),

                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Our Collection',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    Text(
                      '${displayedProducts.length} Products',

                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),

            // Empty Results
            if (displayedProducts.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(40),

                  child: Column(
                    children: [
                      const Icon(
                        Icons.search_off_rounded,
                        size: 80,
                        color: Colors.grey,
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        'No shoes found',

                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      TextButton(
                        onPressed: () {
                          setState(() {
                            selectedFilter = 'All';
                            searchQuery = '';
                            currentIndex = 0;

                            searchController.clear();
                          });
                        },

                        child: const Text(
                          'Show all products',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            // Product Grid
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),

              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 250,
                  mainAxisExtent: 265,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 20,
                ),

                delegate: SliverChildBuilderDelegate((context, index) {
                  final product = displayedProducts[index];

                  return ProductCard(
                    product: product,

                    isFavorite: favorites.contains(product['id']),

                    onFavorite: () {
                      toggleFavorite(product['id']);
                    },

                    onTap: () {
                      openProduct(product);
                    },
                  );
                }, childCount: displayedProducts.length),
              ),
            ),
          ],
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        indicatorColor: primaryColor,
        selectedIndex: currentIndex,

        onDestinationSelected: (index) {
          if (index == 2) {
            openCart();
            return;
          }

          setState(() {
            currentIndex = index;
            selectedFilter = 'All';
            searchQuery = '';
            searchController.clear();
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),

          NavigationDestination(
            icon: Icon(Icons.favorite_border_rounded),
            selectedIcon: Icon(Icons.favorite_rounded),
            label: 'Favorites',
          ),

          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag),
            label: 'Cart',
          ),
        ],
      ),
    );
  }

  // Reusable Promotional Banner
  Widget buildBanner() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),

        gradient: const LinearGradient(
          colors: [Color(0xFF313131), Color(0xFF101010)],

          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),

      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  'NEW ARRIVAL',

                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 12,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'NIKE\nAIR MAX',

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 29,
                    fontWeight: FontWeight.w900,
                    height: 1.1,
                  ),
                ),

                const SizedBox(height: 18),

                ElevatedButton(
                  onPressed: () {
                    openProduct(products[4]);
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.black,
                    elevation: 0,

                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),

                  child: const Text(
                    'Shop Now',

                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Transform.rotate(
              angle: -0.25,

              child: Image.asset(
                products[4]['imageUrl'],
                height: 160,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
