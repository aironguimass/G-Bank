import 'package:flutter/material.dart';
import 'package:projeto_flutter/models/card_model.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:projeto_flutter/screens/add_card_screen.dart';

class CreditCardScreen extends StatefulWidget {
  const CreditCardScreen({super.key});

  @override
  State<CreditCardScreen> createState() => _CreditCardScreenState();
}

class _CreditCardScreenState extends State<CreditCardScreen> {
  int? selectedIndex;
  double currentPage = 0;
  bool isLoading = true;

  final PageController _controller = PageController(viewportFraction: 0.8);

  @override
  void initState() {
    super.initState();

    _loadCards();

    _controller.addListener(() {
      setState(() {
        currentPage = _controller.page ?? 0;
      });
    });
  }

  void _showCardOptions(CardModel card) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min, // Ajusta o tamanho ao conteúdo
          children: [
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.edit, color: Colors.blue),
              title: const Text('Editar Cartão'),
              onTap: () async {
                Navigator.pop(context); // Fecha o menu
                await updateCard(card); // Chama sua função de editar
                _loadCards(); // Recarrega para ver a mudança
              },
            ),
            // Botão de Excluir
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text(
                'Excluir Cartão',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () async {
                Navigator.pop(context); // Fecha o menu
                await deleteCardd(card.id); // Chama sua função de deletar
                _loadCards(); // Recarrega a lista para o cartão sumir
              },
            ),
            // Botão de Voltar/Cancelar
            ListTile(
              leading: const Icon(Icons.close),
              title: const Text('Voltar'),
              onTap: () => Navigator.pop(context),
            ),

            const SizedBox(height: 20),
          ],
        );
      },
    );
  }

  Color _hexToColor(String hex) {
    hex = hex.replaceAll('#', '');
    return Color(int.parse('0xFF$hex'));
  }

  Future<void> updateCard(CardModel card) async {
    // Preenche os campos com os dados atuais do cartão
    final nameCtrl = TextEditingController(text: card.holder);
    final last4Ctrl = TextEditingController(text: card.last4);
    final expiresCtrl = TextEditingController(text: card.expires);
    final brandCtrl = TextEditingController(text: card.brand);

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Editar Cartão'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Nome no Cartão'),
              ),
              TextField(
                controller: brandCtrl,
                decoration: const InputDecoration(
                  labelText: 'Banco (Ex: Millennium)',
                ),
              ),
              TextField(
                controller: last4Ctrl,
                decoration: const InputDecoration(
                  labelText: 'Últimos 4 dígitos',
                ),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: expiresCtrl,
                decoration: const InputDecoration(
                  labelText: 'Expiração (MM/AA)',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              final url = Uri.parse(
                'https://69ededf39163f839f8925216.mockapi.io/wallet/cards/${card.id}',
              );

              // Enviamos o PUT com os novos textos, mas mantendo as cores originais
              await http.put(
                url,
                headers: {'Content-Type': 'application/json'},
                body: jsonEncode({
                  "holder": nameCtrl.text,
                  "last4": last4Ctrl.text,
                  "expires": expiresCtrl.text,
                  "brand": brandCtrl.text,
                  // Mantemos as cores que o cartão já tinha para não mudar o visual
                  "color1":
                      '#${card.gradient[0].value.toRadixString(16).substring(2)}',
                  "color2":
                      '#${card.gradient[1].value.toRadixString(16).substring(2)}',
                }),
              );

              if (mounted) Navigator.pop(context); // Fecha o popup
              _loadCards(); // Recarrega a lista para mostrar o novo nome na tela
            },
            child: const Text('Salvar Alterações'),
          ),
        ],
      ),
    );
  }

  Future<void> _loadCards() async {
    final url = Uri.parse(
      'https://69ededf39163f839f8925216.mockapi.io/wallet/cards',
    );
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (!mounted) return;

      setState(() {
        isLoading = false;
        cards = List<CardModel>.from(
          data.map((item) {
            return CardModel(
              id: item['id'],
              holder: item['holder'],
              last4: item['last4'],
              expires: item['expires'],
              brand: item['brand'],
              gradient: [
                _hexToColor(item['color1']),
                _hexToColor(item['color2']),
              ],
            );
          }),
        );
      });
    }
  }

  Future<void> deleteCardd(String id) async {
    final url = Uri.parse(
      'https://69ededf39163f839f8925216.mockapi.io/wallet/cards/$id',
    );
    await http.delete(url);
  }

  List<CardModel> cards = [];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cartões')),

      body: Stack(
        children: [
          SafeArea(
            child: SizedBox(
              height: 260,
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : PageView.builder(
                      controller: _controller,
                      itemCount: cards.length + 1,
                      padEnds: false,
                      itemBuilder: (context, index) {
                        final child = index == cards.length
                            ? _AddCardView(onReload: _loadCards)
                            : GestureDetector(
                                onLongPress: () {
                                  setState(() {
                                    _showCardOptions(cards[index]);
                                  });
                                },
                                child: _CreditCardView(data: cards[index]),
                              );

                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 27,
                          ),
                          child: child,
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CreditCardView extends StatelessWidget {
  final CardModel data;

  const _CreditCardView({required this.data});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 9,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: AspectRatio(
        aspectRatio: 1.586,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: data.gradient,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.credit_card, color: Colors.white, size: 25),
                  Text(
                    data.brand,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              Text(
                '**** **** **** ${data.last4}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  letterSpacing: 3,
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    data.holder,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  Text(
                    data.expires,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddCardView extends StatelessWidget {
  final VoidCallback onReload;
  const _AddCardView({required this.onReload});
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: AspectRatio(
        aspectRatio: 1.586,
        child: InkWell(
          onTap: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddCardScreen()),
            );
            onReload();
          },

          // abrir formulário de novo cartão
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white24),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add,
                    size: 60,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Add Card',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
