import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  final List<Product> cartItems;
  final ValueChanged<Product> onAddToCart;

  const HomeScreen({
    super.key,
    required this.cartItems,
    required this.onAddToCart,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> _allProducts = [];
  String _searchQuery = '';
  bool _isLoading = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isLoading) {
      _loadProducts();
    }
  }

  Future<void> _loadProducts() async {
    final jsonStr = await DefaultAssetBundle.of(context)
        .loadString('assets/data/products.json');
    final List<dynamic> decoded = json.decode(jsonStr) as List<dynamic>;
    if (!mounted) return;
    setState(() {
      _allProducts = decoded
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList();
      _isLoading = false;
    });
  }

  List<Product> get _filteredProducts {
    if (_searchQuery.trim().isEmpty) return _allProducts;
    final query = _searchQuery.toLowerCase();
    return _allProducts.where((p) {
      return p.name.toLowerCase().contains(query) ||
          p.tagline.toLowerCase().contains(query) ||
          p.category.toLowerCase().contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Discover',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                          color: Color(0xFF1D1D1F),
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Find your perfect device.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF86868B),
                        ),
                      ),
                    ],
                  ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/cart');
                        },
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: const EdgeInsets.all(10),
                        ),
                        icon: const Icon(
                          Icons.shopping_bag_outlined,
                          color: Color(0xFF1D1D1F),
                        ),
                      ),
                      if (widget.cartItems.isNotEmpty)
                        Positioned(
                          right: 2,
                          top: 2,
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: const BoxDecoration(
                              color: Color(0xFF0071E3),
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${widget.cartItems.length}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 14),
              TextField(
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search products',
                  hintStyle: const TextStyle(
                    color: Color(0xFF86868B),
                    fontSize: 14,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: Color(0xFF86868B),
                    size: 20,
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF0F0F3),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 82,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/banner.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFF5F5F7), Color(0xFFE8EEF7)],
                          ),
                        ),
                        alignment: Alignment.centerLeft,
                        child: const Text(
                          'GIFT STORE — Special Tech Collection',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                            color: Color(0xFF1D1D1F),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _filteredProducts.isEmpty
                        ? const Center(
                            child: Text(
                              'Aramanizla eslesen urun bulunamadi.',
                              style: TextStyle(color: Color(0xFF86868B)),
                            ),
                          )
                        : GridView.builder(
                            padding: const EdgeInsets.only(bottom: 18),
                            itemCount: _filteredProducts.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 14,
                              mainAxisSpacing: 14,
                              childAspectRatio: 0.76,
                            ),
                            itemBuilder: (context, index) {
                              final product = _filteredProducts[index];
                              return ProductCard(
                                product: product,
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    '/detail',
                                    arguments: product,
                                  );
                                },
                              );
                            },
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
