import 'package:flutter/material.dart';
import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatefulWidget {
  const MiniKatalogApp({super.key});

  @override
  State<MiniKatalogApp> createState() => _MiniKatalogAppState();
}

class _MiniKatalogAppState extends State<MiniKatalogApp> {
  final List<Product> _cartItems = [];

  void _addToCart(Product product) {
    setState(() {
      _cartItems.add(product);
    });
  }

  void _removeFromCartAt(int index) {
    setState(() {
      _cartItems.removeAt(index);
    });
  }

  void _clearCart() {
    setState(() {
      _cartItems.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog Uygulamasi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF0071E3),
        scaffoldBackgroundColor: const Color(0xFFFAFAFC),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(
              cartItems: _cartItems,
              onAddToCart: _addToCart,
            ),
        '/detail': (context) => ProductDetailScreen(
              cartItems: _cartItems,
              onAddToCart: _addToCart,
            ),
        '/cart': (context) => CartScreen(
              cartItems: _cartItems,
              onRemoveAt: _removeFromCartAt,
              onClearCart: _clearCart,
            ),
      },
    );
  }
}
