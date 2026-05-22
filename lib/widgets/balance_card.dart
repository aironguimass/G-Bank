import 'package:flutter/material.dart';

class BalanceCard extends StatelessWidget {
  final String balance;
  final bool isVisible;
  final VoidCallback onToggle;
  final VoidCallback onVerCarteira;

  const BalanceCard({
    super.key,
    required this.balance,
    required this.isVisible,
    required this.onToggle,
    required this.onVerCarteira,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.cardColor;
    final textColor = theme.colorScheme.onSurface;

    return Card(
      elevation: 0,
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SizedBox(
        height: 150,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Expanded(
                child: Stack(
                  children: [
                    // TITULO + VISIBILITY
                    Positioned(
                      //posicao do Saldo disponivel
                      top: 0,
                      left: 0,
                      child: Row(
                        children: [
                          Text(
                            'Saldo disponível',
                            style: TextStyle(color: textColor, fontSize: 17),
                          ),

                          const SizedBox(width: 10),

                          IconButton(
                            splashRadius: 25,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            icon: Icon(
                              isVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: textColor,
                              size: 23,
                            ),
                            onPressed: onToggle,
                          ),
                        ],
                      ),
                    ),
                    // SALDO
                    Positioned(
                      //posicao do saldo
                      top: 45,
                      left: 0,
                      child: Text(
                        isVisible ? balance : '€ •••••••',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 25,
                          letterSpacing: 1,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 100,
                      left: 1,
                      child: Text(
                        'Tudo que tens, num só lugar',
                        style: TextStyle(
                          fontSize: 11,
                          color: textColor.withOpacity(0.6),
                        ),
                      ),
                    ),
                    Align(
                      //posicao carteira
                      alignment: AlignmentGeometry.centerRight,

                      child: FilledButton.icon(
                        onPressed: onVerCarteira,
                        icon: Icon(
                          Icons.account_balance_wallet_outlined,
                          color: textColor,
                          size: 18,
                        ),
                        label: Text(
                          'Carteira',
                          style: TextStyle(color: textColor),
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: theme.colorScheme.primary
                              .withOpacity(0.15),
                          foregroundColor: textColor,
                          padding: const EdgeInsets.symmetric(
                            //forma e tamanho do botao carteira
                            horizontal: 14,
                            vertical: 10,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // BOTÃO VER CARTEIRA
            ],
          ),
        ),
      ),
    );
  }
}
