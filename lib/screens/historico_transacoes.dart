import 'package:flutter/material.dart';
import 'package:projeto_flutter/models/transaction_model.dart';

const List<TransactionModel> transactions = [
  TransactionModel(
    empresa: 'Amazon',
    valor: '- € 45.99',
    data: 'Hoje',
    icon: Icons.shopping_bag,
  ),
  TransactionModel(
    empresa: 'Pingo Doce',
    valor: '- € 22.40',
    data: 'Hoje',
    icon: Icons.shopping_cart,
  ),
  TransactionModel(
    empresa: 'Salário',
    valor: '+ € 3,500',
    data: 'Ontem',
    icon: Icons.account_balance,
  ),
  TransactionModel(
    empresa: 'Uber',
    valor: '- € 12.30',
    data: 'Ontem',
    icon: Icons.directions_car,
  ),
  TransactionModel(
    empresa: 'Netflix',
    valor: '- € 15.99',
    data: 'Abr 29',
    icon: Icons.movie,
  ),
  TransactionModel(
    empresa: 'Freelance',
    valor: '+ € 400',
    data: 'Abr 27',
    icon: Icons.work,
  ),
  TransactionModel(
    empresa: 'Starbucks',
    valor: '- € 6.50',
    data: 'Abr 26',
    icon: Icons.coffee,
  ),
  TransactionModel(
    empresa: 'Transferência',
    valor: '+ € 200',
    data: 'Abr 25',
    icon: Icons.swap_horiz,
  ),
  TransactionModel(
    empresa: 'Zara',
    valor: '- € 29.99',
    data: 'Abr 23',
    icon: Icons.store,
  ),
  TransactionModel(
    empresa: 'Restaurante Lisboa',
    valor: '- € 34.50',
    data: 'Abr 21',
    icon: Icons.restaurant,
  ),
  TransactionModel(
    empresa: 'Vodafone',
    valor: '- € 21.50',
    data: 'Abr 20',
    icon: Icons.smartphone,
  ),
  TransactionModel(
    empresa: 'Reembolso',
    valor: '+ € 25.00',
    data: 'Abr 18',
    icon: Icons.reply,
  ),
  TransactionModel(
    empresa: 'Oficina Seu Jorge',
    valor: '- € 160.50',
    data: 'Abr 15',
    icon: Icons.car_repair,
  ),
  TransactionModel(
    empresa: 'CP Comboios',
    valor: '- € 55.50',
    data: 'Abr 10',
    icon: Icons.directions_transit,
  ),
  TransactionModel(
    empresa: 'IPCA',
    valor: '- € 70.00',
    data: 'Mar 30',
    icon: Icons.school,
  ),
  TransactionModel(
    empresa: 'Ginásio',
    valor: '- € 29.99',
    data: 'Mar 28',
    icon: Icons.fitness_center,
  ),
  TransactionModel(
    empresa: 'Galp',
    valor: '- € 65.00',
    data: 'Mar 25',
    icon: Icons.local_gas_station,
  ),
  TransactionModel(
    empresa: 'Cinema',
    valor: '- € 11.00',
    data: 'Mar 20',
    icon: Icons.movie,
  ),
  TransactionModel(
    empresa: 'Transferência enviada',
    valor: '- € 150',
    data: 'Mar 18',
    icon: Icons.swap_horiz,
  ),
  TransactionModel(
    empresa: 'Prémio',
    valor: '+ € 100',
    data: 'Mar 15',
    icon: Icons.emoji_events,
  ),
  TransactionModel(
    empresa: 'Farmácia',
    valor: '- € 17.60',
    data: 'Mar 12',
    icon: Icons.local_pharmacy,
  ),
  TransactionModel(
    empresa: 'Bolt',
    valor: '- € 9.70',
    data: 'Mar 10',
    icon: Icons.directions_car,
  ),
  TransactionModel(
    empresa: 'Venda OLX',
    valor: '+ € 80',
    data: 'Mar 08',
    icon: Icons.sell,
  ),
  TransactionModel(
    empresa: 'EDP',
    valor: '- € 60.30',
    data: 'Fev 28',
    icon: Icons.flash_on,
  ),
  TransactionModel(
    empresa: 'McDonald\'s',
    valor: '- € 8.90',
    data: 'Fev 25',
    icon: Icons.fastfood,
  ),
  TransactionModel(
    empresa: 'Salário',
    valor: '+ € 3,200',
    data: 'Fev 24',
    icon: Icons.account_balance,
  ),
  TransactionModel(
    empresa: 'Uber Eats',
    valor: '- € 18.70',
    data: 'Fev 23',
    icon: Icons.delivery_dining,
  ),
  TransactionModel(
    empresa: 'Amazon',
    valor: '- € 27.99',
    data: 'Fev 22',
    icon: Icons.shopping_bag,
  ),
  TransactionModel(
    empresa: 'Freelance',
    valor: '+ € 250',
    data: 'Fev 21',
    icon: Icons.work,
  ),
  TransactionModel(
    empresa: 'Zara',
    valor: '- € 39.90',
    data: 'Fev 20',
    icon: Icons.store,
  ),
  TransactionModel(
    empresa: 'Reembolso',
    valor: '+ € 12.50',
    data: 'Fev 19',
    icon: Icons.reply,
  ),
  TransactionModel(
    empresa: 'Pingo Doce',
    valor: '- € 33.20',
    data: 'Fev 18',
    icon: Icons.shopping_cart,
  ),
  TransactionModel(
    empresa: 'Vodafone',
    valor: '- € 21.50',
    data: 'Fev 17',
    icon: Icons.smartphone,
  ),
  TransactionModel(
    empresa: 'Galp',
    valor: '- € 72.00',
    data: 'Fev 16',
    icon: Icons.local_gas_station,
  ),
  TransactionModel(
    empresa: 'Cinema NOS',
    valor: '- € 10.00',
    data: 'Fev 15',
    icon: Icons.movie,
  ),
  TransactionModel(
    empresa: 'Transferência recebida',
    valor: '+ € 90',
    data: 'Fev 14',
    icon: Icons.swap_horiz,
  ),
  TransactionModel(
    empresa: 'Restaurante Porto',
    valor: '- € 41.00',
    data: 'Fev 13',
    icon: Icons.restaurant,
  ),
  TransactionModel(
    empresa: 'Ginásio',
    valor: '- € 29.99',
    data: 'Fev 12',
    icon: Icons.fitness_center,
  ),
  TransactionModel(
    empresa: 'Farmácia',
    valor: '- € 14.80',
    data: 'Fev 11',
    icon: Icons.local_pharmacy,
  ),
  TransactionModel(
    empresa: 'Bolt',
    valor: '- € 7.50',
    data: 'Fev 10',
    icon: Icons.directions_car,
  ),
  TransactionModel(
    empresa: 'Venda Marketplace',
    valor: '+ € 60',
    data: 'Fev 09',
    icon: Icons.sell,
  ),
  TransactionModel(
    empresa: 'EDP',
    valor: '- € 58.40',
    data: 'Fev 08',
    icon: Icons.flash_on,
  ),
  TransactionModel(
    empresa: 'McDonald\'s',
    valor: '- € 9.20',
    data: 'Fev 07',
    icon: Icons.fastfood,
  ),
  TransactionModel(
    empresa: 'Prémio',
    valor: '+ € 120',
    data: 'Fev 06',
    icon: Icons.emoji_events,
  ),
  TransactionModel(
    empresa: 'Fnac',
    valor: '- € 22.00',
    data: 'Fev 05',
    icon: Icons.store,
  ),
];

class TransactionHistory extends StatelessWidget {
  const TransactionHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Histórico de Transações')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: transactions.length,
        separatorBuilder: (_, _) => const Divider(),
        itemBuilder: (context, i) {
          final t = transactions[i];
          final isCredit = t.isCredit;
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              child: Icon(
                t.icon,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
            title: Text(t.empresa),
            subtitle: Text(t.data),
            trailing: Text(
              t.valor,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isCredit ? Colors.green : Colors.red,
              ),
            ),
          );
        },
      ),
    );
  }
}
