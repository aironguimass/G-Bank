import 'dart:convert';
import 'package:http/http.dart' as http;

class CurrencyService {
  // O nome tem que ser buscarCotacoes
  static Future<Map<String, dynamic>> buscarCotacoes() async {
    final url = Uri.parse(
      'https://economia.awesomeapi.com.br/last/EUR-BRL,EUR-USD',
    );

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Erro ao buscar dados');
      }
    } catch (e) {
      throw Exception('Falha na conexão: $e');
    }
  }
}
