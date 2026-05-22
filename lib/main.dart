import 'package:flutter/material.dart';
import 'package:projeto_flutter/screens/cartao_credito.dart';
import 'package:projeto_flutter/screens/controle_orcamento.dart';
import 'package:projeto_flutter/screens/conversor_moeda.dart';
import 'package:projeto_flutter/screens/enviar_dinheiro.dart';
import 'package:projeto_flutter/screens/historico_transacoes.dart';
import 'package:projeto_flutter/screens/informacao_despesas.dart';
import 'package:projeto_flutter/screens/pagamento_contas.dart';
import 'package:projeto_flutter/screens/visao_geral_carteira.dart';
import 'package:projeto_flutter/screens/support.dart';
import 'package:projeto_flutter/screens/profile_Settings.dart';
import 'package:projeto_flutter/models/moedas.dart';
import 'package:projeto_flutter/widgets/action_button.dart';
import 'package:projeto_flutter/widgets/balance_card.dart';
import 'package:projeto_flutter/widgets/currency_card.dart';
import 'package:projeto_flutter/models/transaction_model.dart';
import 'package:provider/provider.dart';
import 'package:projeto_flutter/theme/app_themes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends ChangeNotifier {
  static const String _themeKey = 'isDarkMode';
  ThemeMode _thememode = ThemeMode.dark;

  ThemeMode get thememode => _thememode;

  bool get isDark => _thememode == ThemeMode.dark;

  ThemeController() {
    _loadTheme();
  }

  void toggleTheme() async {
    _thememode = (_thememode == ThemeMode.dark)
        ? ThemeMode.light
        : ThemeMode.dark;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isDark);
  }

  void _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_themeKey) ?? true;
    _thememode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final ThemeController themeController = ThemeController();

  runApp(
    ChangeNotifierProvider.value(value: themeController, child: const App()),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeController>();

    return MaterialApp(
      title: 'Carteira',
      debugShowCheckedModeBanner: false,
      themeMode: theme.thememode,
      theme: AppThemes.light,
      darkTheme: AppThemes.dark,
      home: const Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class HomeDashboard extends StatelessWidget {
  final Function(BuildContext, Widget) abrir;
  final bool visivel;
  final VoidCallback onToggle;
  final List<Moeda> moedas;

  const HomeDashboard({
    super.key,
    required this.abrir,
    required this.visivel,
    required this.onToggle,
    required this.moedas,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 12, right: 12, top: 45),
        child: Column(
          children: [
            BalanceCard(
              balance: '€ 22.870,00',
              isVisible: visivel,
              onToggle: onToggle,
              onVerCarteira: () => abrir(context, const WalletOverview()),
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 105,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  QuickActionButton(
                    icon: Icons.send,
                    label: 'Enviar',
                    onTap: () => abrir(context, const SendMoney()),
                  ),
                  QuickActionButton(
                    icon: Icons.credit_card,
                    label: 'Cartões',
                    onTap: () => abrir(context, const CreditCardScreen()),
                  ),
                  QuickActionButton(
                    icon: Icons.receipt_long,
                    label: 'Contas',
                    onTap: () => abrir(context, const BillPayment()),
                  ),
                  QuickActionButton(
                    icon: Icons.pie_chart_outline,
                    label: 'Orçamento',
                    onTap: () => abrir(context, const BudgetTracker()),
                  ),
                  QuickActionButton(
                    icon: Icons.swap_horiz,
                    label: 'Despesas',
                    onTap: () => abrir(context, const ExpenseBreakdown()),
                  ),
                  QuickActionButton(
                    icon: Icons.history,
                    label: 'Histórico',
                    onTap: () => abrir(context, const TransactionHistory()),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 1),
            //adicionar card moedas paises
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  ...moedas.map(
                    (m) => CurrencyCard(
                      moeda: m.code,
                      saldo: m.saldo,
                      flag: m.flag,
                      visivel: visivel,
                    ),
                  ),

                  CurrencyCard(
                    moeda: '',
                    saldo: '',
                    flag: '',
                    isAddCard: true,
                    visivel: visivel,
                    onAdd: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Adicionar Moeda'),
                          content: const Text(
                            'Funcionalidade em desenvolvimento',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('ok'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),

            _miniHistorico(context, abrir),
          ],
        ),
      ),
    );
  }

  Widget _miniHistorico(
    BuildContext context,
    Function(BuildContext, Widget) abrir,
  ) {
    final ultimas = transactions.take(8).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Transações', style: Theme.of(context).textTheme.titleMedium),
            TextButton(
              onPressed: () => abrir(context, const TransactionHistory()),
              child: const Text('Ver mais'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 300,
          child: ListView.separated(
            itemCount: ultimas.length,
            separatorBuilder: (_, _) => Divider(
              height: 10,

              indent: 20,
              endIndent: 20,
              color: Theme.of(context).dividerColor,
            ),
            itemBuilder: (context, i) {
              final TransactionModel t = ultimas[i];
              final isCredit = t.isCredit;

              return ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(t.empresa),
                subtitle: Text(t.data),
                trailing: Text(
                  t.valor,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isCredit ? Colors.green : Colors.red,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _HomeState extends State<Home> {
  int _index = 0;
  bool _mostrarSaldo = true;

  List<Moeda> moedasList = [
    Moeda(code: 'EUR', saldo: '2.500,00', flag: 'assets/flags/eu.png'),
    Moeda(code: 'USD', saldo: '1.500,00', flag: 'assets/flags/us.png'),
    Moeda(code: 'BRL', saldo: '5.500,00', flag: 'assets/flags/br.png'),
  ];

  List<Widget> get _screens => [
    HomeDashboard(
      abrir: _abrir,
      visivel: _mostrarSaldo,
      onToggle: () {
        setState(() {
          _mostrarSaldo = !_mostrarSaldo;
        });
      },
      moedas: moedasList,
    ),
    const CreditCardScreen(),
    const WalletOverview(),
    const CurrencyConverter(),
    const Support(),
  ];

  void _abrir(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.colorScheme.onSurface;

    return Scaffold(
      extendBody: true,
      appBar: _index == 0
          ? AppBar(
              leadingWidth: 66,
              toolbarHeight: 66,
              leading: Padding(
                padding: const EdgeInsets.only(left: 20, top: 5),
                child: Material(
                  color: Colors.transparent,
                  shape: const CircleBorder(),
                  clipBehavior: Clip.antiAlias,

                  child: InkWell(
                    //PARA DESENVOLVER PERFIL BOTAO DO PROFILE

                    // GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const ProfileSettings(),
                        ),
                      );
                    },

                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: theme.colorScheme.primary.withOpacity(
                        0.15,
                      ),
                      child: Icon(Icons.person, size: 25),
                    ),
                  ),
                ),
              ),

              titleSpacing: 15,
              title: Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  'Airon Guimaraes',
                  style: TextStyle(color: textColor, fontSize: 17),
                ),
              ),
            )
          : null,
      body: _screens[_index],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        selectedItemColor: Theme.of(context).colorScheme.primary,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card),
            label: 'Cartões',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'Carteiras',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz),
            label: 'Conversor',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.support_agent_sharp),
            label: 'Suporte',
          ),
        ],
      ),
    );
  }
}
