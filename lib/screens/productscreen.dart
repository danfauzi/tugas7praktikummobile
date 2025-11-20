import 'package:flutter/material.dart';
import 'package:tugas7/models/cart.dart';
import 'package:tugas7/models/product.dart';
import 'package:tugas7/screens/cartscreen.dart';
import 'package:provider/provider.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> product = [
      Product('Iphone 17 Pro Max'),
      Product('Xiaomi 14T'),
      Product('Macbook Pro'),
      Product('Asus TUF'),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text('Produk terlaris Tahun Ini'),
        actions: [
          Padding(
            padding: EdgeInsetsGeometry.only(right: 20),
            child: Consumer<Cart>(
              builder: (context, cart, child) {
                return Badge(
                  label: Text('${cart.totalItems}'),
                  isLabelVisible: cart.totalItems > 0,
                  child: IconButton(
                    onPressed: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cartscreen(),
                        )
                      );
                    },
                    icon: Icon(Icons.shopping_cart)
                  ),
                );
              },
            ),
          )
        ],
      ),
      body: ListView.builder(
        itemCount: product.length,
        itemBuilder: (context, index){
          final Product = product[index];
          return ListTile(
            title:  Text(Product.nama),
            trailing: IconButton(
              onPressed:(){
                Provider.of<Cart>(context, listen: false).add(Product);
              } ,
              icon: Icon(Icons.add_shopping_cart)
            ),
          );
        }
      ),
    );
  }
}