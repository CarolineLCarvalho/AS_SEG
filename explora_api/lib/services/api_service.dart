
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/produto.dart';

class ApiService {
  Future<List<Produto>> buscarProdutos() async {
    final url = Uri.parse(
      'https://dummyjson.com/products?limit=10',
    );

    final resposta = await http.get(url);

    if (resposta.statusCode == 200) {
      final dados = jsonDecode(resposta.body);

      final List produtosJson = dados['products'];

      return produtosJson
          .map((produto) => Produto.fromJson(produto))
          .toList();
    } else {
      throw Exception('Erro ao carregar produtos');
    }
  }
}
