import 'package:flutter/material.dart';

class CardModel {
  final String id;
  final String holder;
  final String last4;
  final String expires;
  final String brand;
  final List<Color> gradient;

  CardModel({
    required this.id,
    required this.holder,
    required this.last4,
    required this.expires,
    required this.brand,
    required this.gradient,
  });
}
