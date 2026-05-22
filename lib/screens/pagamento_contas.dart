import 'package:flutter/material.dart';

const _bills = [
  {'name': 'Energia', 'amount': '€ 85', 'venc': 'Mar 5', 'paid': false},
  {'name': 'Internet', 'amount': '€ 45', 'venc': 'Mar 8', 'paid': true},
  {'name': 'Água', 'amount': '€ 62', 'venc': 'Mar 10', 'paid': false},
  {'name': 'Telemóvel', 'amount': '€ 120', 'venc': 'Mar 30', 'paid': true},
];

class BillPayment extends StatelessWidget {
  const BillPayment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gerenciamento de Contas')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Theme.of(context).colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Valor total de contas deste mês',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text(
                        '€ 312',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ..._bills.map(
            (b) => Card(
              child: ListTile(
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.receipt_long),
                ),
                title: Text(b['name'] as String),
                subtitle: Text('${b['venc']}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      b['amount'] as String,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(width: 8),
                    if (b['paid'] as bool)
                      Icon(Icons.check_circle, color: Colors.green, size: 24),
                    //: Icon(Icons.close, color: Colors.red, size: 24),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
