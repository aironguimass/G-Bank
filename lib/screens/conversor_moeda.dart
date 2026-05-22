import 'package:flutter/material.dart';
import 'package:projeto_flutter/services/currency_service.dart';

class CurrencyConverter extends StatefulWidget {
  const CurrencyConverter({super.key});

  @override
  State<CurrencyConverter> createState() => _CurrencyConverterState();
}

class _CurrencyConverterState extends State<CurrencyConverter> {
  final TextEditingController _amountController = TextEditingController();
  String _selectedCurrency = 'USD'; // Moeda destino inicial
  String _result = '';
  bool _isLoading = false;

  //  taxas para o visual de baixo e para caso a internet falhe
  final List<Map<String, dynamic>> _rates = [
    {'code': 'USD', 'name': 'Dólar Americano', 'rate': 1.08},
    {'code': 'BRL', 'name': 'Real Brasileiro', 'rate': 5.45},
    {'code': 'GBP', 'name': 'British Pound', 'rate': 0.85},
    {'code': 'JPY', 'name': 'Japanese Yen', 'rate': 162.0},
  ];

  Future<void> _handleConversion() async {
    // Se o campo estiver vazio, não faz nada
    if (_amountController.text.isEmpty) return;

    setState(() => _isLoading = true);

    try {
      // Tenta buscar na API
      final cotacoes = await CurrencyService.buscarCotacoes();

      // PROTEÇÃO: Se o usuário saiu da tela enquanto a API respondia, para aqui.
      if (!mounted) return;

      double valorInserido =
          double.tryParse(_amountController.text.replaceAll(',', '.')) ?? 0;
      double taxa = 1.0;

      // Busca a taxa específica na API baseada na seleção
      if (_selectedCurrency == 'BRL') {
        taxa = double.parse(cotacoes['EURBRL']['bid']);
      } else if (_selectedCurrency == 'USD') {
        taxa = double.parse(cotacoes['EURUSD']['bid']);
      } else {
        // Se for outra moeda da sua lista, usa o valor fixo
        taxa = _rates.firstWhere((r) => r['code'] == _selectedCurrency)['rate'];
      }

      setState(() {
        double calculo = valorInserido * taxa;
        _result =
            '${calculo.toStringAsFixed(2).replaceAll('.', ',')} $_selectedCurrency';
      });
    } catch (e) {
      // Verifica se a tela ainda existe antes de mostrar erro/resultado offline
      if (!mounted) return;

      double valorInserido =
          double.tryParse(_amountController.text.replaceAll(',', '.')) ?? 0;
      double taxaFixa = _rates.firstWhere(
        (r) => r['code'] == _selectedCurrency,
      )['rate'];

      setState(() {
        double calculo = valorInserido * taxaFixa;
        _result =
            '${calculo.toStringAsFixed(2).replaceAll('.', ',')} $_selectedCurrency (Offline)';
      });
    } finally {
      // PROTEÇÃO FINAL: Só desliga o loading se a tela ainda estiver lá
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Conversor de Moeda')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      controller: _amountController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Valor para converter',
                        prefixText: '€ ',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedCurrency,
                      decoration: const InputDecoration(
                        labelText: 'Para qual moeda?',
                        border: OutlineInputBorder(),
                      ),
                      items: _rates
                          .map(
                            (r) => DropdownMenuItem<String>(
                              value: r['code'] as String,
                              child: Text('${r['code']} - ${r['name']}'),
                            ),
                          )
                          .toList(),
                      onChanged: (val) =>
                          setState(() => _selectedCurrency = val!),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // BOTÃO DE CONVERTER
            FilledButton.icon(
              onPressed: _isLoading ? null : _handleConversion,
              icon: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.refresh),
              label: const Text(
                'CONVERTER',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              style: FilledButton.styleFrom(
                minimumSize: const Size(double.infinity, 54),
              ),
            ),

            const SizedBox(height: 25),

            // CARD DE RESULTADO - Só aparece se tiver resultado
            if (_result.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withOpacity(0.5),
                  ),
                ),
                child: Column(
                  children: [
                    const Text(
                      'VALOR CONVERTIDO',
                      style: TextStyle(fontSize: 12, letterSpacing: 1.2),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _result,
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 30),
            // const Align(
            //   alignment: Alignment.centerLeft,
            //   child: Text(
            //     'Taxas de Referência (Base EUR)',
            //     style: TextStyle(fontWeight: FontWeight.bold),
            //   ),
            // ),
            // const SizedBox(height: 10),

            // // SEUS CARDS ORIGINAIS
            // ..._rates.map(
            //   (r) => Card(
            //     margin: const EdgeInsets.only(bottom: 8),
            //     child: ListTile(
            //       leading: CircleAvatar(child: Text(r['code'][0])),
            //       title: Text(r['name']),
            //       trailing: Text('€ 1 = ${r['rate']} ${r['code']}'),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
