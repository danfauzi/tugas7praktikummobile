import 'package:flutter/material.dart';
import 'package:tugas7/models/cart.dart';
import 'package:provider/provider.dart';

class Cartscreen extends StatelessWidget {
  const Cartscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Keranjang Anda'),
      ),
      body: Consumer<Cart>(
        builder: (context, cart, child) {
          if (cart.items.isEmpty) {
            return Center(child: Text('Keranjang Kosong'));
          }
          return ListView.builder(
            itemCount: cart.items.length,
            itemBuilder: (context, index) {
              var item = cart.items[index];
              return ListTile(
                title: Text(item.nama),
                // Tambahkan tombol hapus di sini
                trailing: IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () {
                    cart.removeItem(item);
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