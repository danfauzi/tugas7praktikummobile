import 'package:flutter/material.dart';
import 'package:tugas7/models/product.dart';

class Cart extends ChangeNotifier {
  final List<Product> _items = [];
  List<Product> get items => _items;
  int get totalItems => _items.length;

  void add(Product product){
    _items.add(product);
    notifyListeners();
  }

  void removeItem(Product item) {
  _items.remove(item);
  notifyListeners();
}
}