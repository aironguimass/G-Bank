import 'package:flutter/material.dart';

class TransactionModel {
  final String empresa;
  final String valor;
  final String data;
  final IconData icon;

  const TransactionModel({
    required this.empresa,
    required this.valor,
    required this.data,
    required this.icon,
  });

  bool get isCredit => valor.startsWith('+');
}
