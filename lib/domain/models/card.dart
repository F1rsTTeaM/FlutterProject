import 'package:flutter/material.dart';

class CardData {
  final String text;
  final String description;
  final IconData icon;
  final String? imageUrl;
  final Color color;

  CardData({
    required this.text,
    required this.description,
    required this.icon,
    required this.imageUrl,
    required this.color,
  });
}