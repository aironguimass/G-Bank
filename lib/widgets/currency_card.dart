import 'package:flutter/material.dart';

class CurrencyCard extends StatelessWidget {
  final String moeda;
  final String saldo;
  final String flag;
  final bool isAddCard;
  final VoidCallback? onAdd;
  final bool visivel;

  const CurrencyCard({
    super.key,
    required this.moeda,
    required this.saldo,
    required this.flag,
    this.isAddCard = false,
    this.onAdd,
    required this.visivel,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(16),

      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        splashColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
        onTap: isAddCard ? onAdd : null,
        child: Container(
          width: 150, //largura dos card das moedas
          margin: const EdgeInsets.only(right: 10),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 40,
                    height: 40, //tamanho da foto dos paises

                    child: ClipOval(
                      child: isAddCard
                          ? Icon(
                              Icons.add_circle_outline,
                              size: 40,
                              color: Theme.of(context).colorScheme.primary,
                            )
                          : Image.asset(flag, fit: BoxFit.cover),
                    ),
                  ),

                  //
                  if (!isAddCard)
                    Text(
                      moeda,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 33), //valor dos cards das moedas

              if (isAddCard)
                Expanded(
                  child: Center(
                    child: Text(
                      'Adicionar moeda',
                      style: TextStyle(fontSize: 15),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.only(left: 3),
                  child: Text(
                    visivel ? saldo : '••••••',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
