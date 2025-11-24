import 'package:flutter/material.dart';
import 'package:tugas6/model/cart_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartModel(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Demo Provider",
      debugShowCheckedModeBanner: false,
      home: ProductPage(),
    );
  }
}

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> products = [
      Product("LAPTOP"),
      Product("MESIN CUCI"),
      Product("KULKAS"),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Data Product"),
        backgroundColor: Colors.blue,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 30),
            child: Consumer<CartModel>(
              builder: (context, cart, child) {
                return Badge(
                  label: Text('${cart.totalItems}'),
                  isLabelVisible: cart.totalItems > 0,
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CartPage(),
                        ),
                      );
                    },
                    icon: Icon(Icons.shopping_cart),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final produk = products[index];

          return ListTile(
            title: Text(produk.nama),
            trailing: IconButton(
              icon: Icon(Icons.add_shopping_cart),
              onPressed: () {
                Provider.of<CartModel>(context, listen: false).add(produk);
              },
            ),
          );
        },
      ),
    );
  }
}

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Keranjang Anda"),
        backgroundColor: Colors.blue,
      ),

      body: Consumer<CartModel>(
        builder: (context, value, child) {
          if (value.items.isEmpty) {
            return Center(child: Text("Keranjang Masih Kosong"));
          }

          return ListView.builder(
            itemCount: value.items.length,
            itemBuilder: (context, index) {
              final product = value.items[index];

              return ListTile(
                title: Text(product.nama),

                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    Provider.of<CartModel>(context, listen: false)
                        .remove(product);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
