import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_item.dart';
import 'cart_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final List<Product> products = [
    Product(name: 'Apples', price: 2.5),
    Product(name: 'Bananas', price: 1.2),
    Product(name: 'Milk', price: 3.0),
    Product(name: 'Bread', price: 2.0),
  ];

  final List<Product> cart = [];

  void _addToCart(Product product) {
    setState(() {
      cart.add(product);
    });
  }

  void _goToCart() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => CartScreen(cart: cart),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: _goToCart,
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (ctx, index) {
          return ProductItem(
            product: products[index],
            onAdd: _addToCart,
          );
        },
      ),
    );
  }
}
