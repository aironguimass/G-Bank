import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  final _holder = TextEditingController();
  final _last4 = TextEditingController();
  final _expires = TextEditingController();
  final _brand = TextEditingController();

  List<Color> _randomGradient() {
    final colors = [
      Colors.blue,
      Colors.green,
      Colors.purple,
      Colors.orange,
      Colors.red,
      Colors.teal,
    ];

    colors.shuffle();
    return [colors[0], colors[1]];
  }

  String _colorToHex(Color c) {
    return '#${c.value.toRadixString(16).substring(2)}';
  }

  Future<void> _save() async {
    final gradient = _randomGradient();

    final url = Uri.parse(
      'https://69ededf39163f839f8925216.mockapi.io/wallet/cards',
    );

    await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "holder": _holder.text,
        "last4": _last4.text,
        "expires": _expires.text,
        "brand": _brand.text,
        "color1": _colorToHex(gradient[0]),
        "color2": _colorToHex(gradient[1]),
      }),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Novo Cartão')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _holder,
              decoration: const InputDecoration(labelText: 'Nome'),
            ),
            TextField(
              controller: _last4,
              decoration: const InputDecoration(labelText: 'Últimos 4 dígitos'),
            ),
            TextField(
              controller: _expires,
              decoration: const InputDecoration(labelText: 'Expiração'),
            ),
            TextField(
              controller: _brand,
              decoration: const InputDecoration(labelText: 'Banco'),
            ),

            const SizedBox(height: 30),

            ElevatedButton(onPressed: _save, child: const Text('Salvar')),
          ],
        ),
      ),
    );
  }
}
