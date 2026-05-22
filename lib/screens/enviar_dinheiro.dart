import 'package:flutter/material.dart';

const List<Map<String, String>> _contacts = [
  {'name': 'Alice', 'avatar': 'A'},
  {'name': 'Beatriz', 'avatar': 'B'},
  {'name': 'Carol', 'avatar': 'C'},
  {'name': 'Mario', 'avatar': 'M'},
];

class SendMoney extends StatelessWidget {
  const SendMoney({super.key});

  @override
  Widget build(BuildContext context) {
    final items = _contacts.take(3).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Enviar Dinheiro')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Montante', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Text(
                      '\$',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          hintText: '0.00',
                          border: InputBorder.none,
                        ),
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text('Enviar para', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _contacts
                  .map(
                    (c) => Column(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          child: Text(c['avatar'] as String),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          c['name'] as String,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 24),
            Text('Recent', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            ...List.generate(
              items.length,

              (i) => ListTile(
                leading: CircleAvatar(
                  child: Text(items[i]['avatar'] as String),
                ),
                title: Text(_contacts[i]['name'] as String),
                subtitle: Text('•••• 0000'),
                trailing: const Icon(Icons.send, color: Colors.green),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () {
                if (!context.mounted) return;

                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Aviso'),
                    content: const Text('Funcionalidade em desenvolvimento'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Ok'),
                      ),
                    ],
                  ),
                );
              },
              style: FilledButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text('Enviar Dinheiro'),
            ),
          ],
        ),
      ),
    );
  }
}
