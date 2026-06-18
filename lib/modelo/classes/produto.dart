import 'dart:convert';

class Produto {
  final int id;
  final String nome;
  final double preco;
  bool favorito;

  Produto({
    required this.id,
    required this.nome,
    required this.preco,
    this.favorito = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'preco': preco,
      'favorito': favorito,
    };
  }

  factory Produto.fromMap(Map<String, dynamic> map) {
    return Produto(
      id: map['id'],
      nome: map['nome'],
      preco: (map['preco']).toDouble(),
      favorito: map['favorito'] ?? false,
    );
  }

  static String encode(List<Produto> produtos) => json.encode(
    produtos.map<Map<String, dynamic>>((p) => p.toMap()).toList(),
  );

  static List<Produto> decode(String produtosJson) =>
      (json.decode(produtosJson) as List<dynamic>)
          .map<Produto>((item) => Produto.fromMap(item))
          .toList();
}