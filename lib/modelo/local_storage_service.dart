import 'package:shared_preferences/shared_preferences.dart';
import 'package:sp_persistencia/modelo/classes/produto.dart';

class LocalStorageService {
  //Constantes que indical a chava shared em que o dado será presistido
  static const String LISTA_PRODUTOS = 'lista_produtos';

  // Salvar a lista
  static Future<void> salvarProdutos( List<Produto> lista) async {
    //instancia a classe sp
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    //converte a lista de produtos em string
    final String encodedData = Produto.encode(lista);
    //Persiste o dadop
    await prefs.setString(LISTA_PRODUTOS, encodedData);
  }

  // Recuperar a lista
  static Future<List<Produto>> carregarProdutos() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? produtosJson = prefs.getString(LISTA_PRODUTOS);

    if (produtosJson == null) return [];

    //RETORNA LISTA DE PRODUTOS
    return Produto.decode(produtosJson);
  }

}
