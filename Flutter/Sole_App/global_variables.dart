import 'package:flutter/material.dart';

const primaryColor = Color(0xFFFFC107);
const backgroundColor = Color(0xFFF5F5F5);
const darkColor = Color(0xFF151515);

final List<String> filters = ['All', 'Nike', 'Adidas', 'Puma', 'Reebok'];

final List<Map<String, dynamic>> products = [
  {
    'id': '0',
    'title': 'Nike Running',
    'price': 2499.00,
    'imageUrl': 'assets/images/shoes_1.png',
    'company': 'Nike',
    'sizes': [7, 8, 9, 10, 11],
    'rating': 4.8,
    'color': Color(0xFFFFE5E5),
    'description': 'Lightweight running shoes with breathable mesh, comfortable cushioning and a flexible outsole.',
  },

  {
    'id': '1',
    'title': 'Adidas Ultraboost',
    'price': 3499.00,
    'imageUrl': 'assets/images/shoes_2.png',
    'company': 'Adidas',
    'sizes': [6, 7, 8, 9, 10],
    'rating': 4.9,
    'color': Color(0xFFE3EAFF),
    'description': 'A comfortable performance shoe featuring a flexible knitted upper and responsive cushioning.',
  },

  {
    'id': '2',
    'title': 'Puma Velocity',
    'price': 1999.00,
    'imageUrl': 'assets/images/shoes_3.png',
    'company': 'Puma',
    'sizes': [7, 8, 9, 10, 11],
    'rating': 4.6,
    'color': Color(0xFFE8F8D5),
    'description': 'Designed for active lifestyles with lightweight construction, breathable materials and a sporty silhouette.',
  },

  {
    'id': '3',
    'title': 'Reebok Classic',
    'price': 1799.00,
    'imageUrl': 'assets/images/shoes_4.png',
    'company': 'Reebok',
    'sizes': [6, 7, 8, 9],
    'rating': 4.5,
    'color': Color(0xFFE6F1EC),
    'description': 'Classic everyday sneakers featuring a clean design, comfortable interior and durable rubber outsole.',
  },

  {
    'id': '4',
    'title': 'Nike Air Max',
    'price': 4999.00,
    'imageUrl': 'assets/images/shoes_5.png',
    'company': 'Nike',
    'sizes': [7, 8, 9, 10, 11, 12],
    'rating': 4.9,
    'color': Color(0xFFFFEADB),
    'description': 'A premium sneaker with layered materials, visible heel cushioning and a modern athletic appearance.',
  },
];

final List<Map<String, dynamic>> cart = [];

final Set<String> favorites = {};
