import 'package:flutter/material.dart';

class Product {
  final String image;
  final String name;
  final String brand;
  final double price;
  final Color bgColor;

  Product({
    required this.image,
    required this.name,
    required this.brand,
    required this.price,
    required this.bgColor,
  });
}
