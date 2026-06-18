import 'package:sp_persistencia/modelo/classes/produto.dart';
import 'package:sp_persistencia/modelo/local_storage_service.dart';

class ListaProdutoController {

  static Future<void> inserirProduto(
      int id,
      String nome,
      double preco) async {

    List<Produto> lista =
    await LocalStorageService.carregarProdutos();

    lista.add(
      Produto(
        id: id,
        nome: nome,
        preco: preco,
      ),
    );

    await LocalStorageService.salvarProdutos(lista);
  }

  static Future<void> deletarProduto(int id) async {

    List<Produto> lista =
    await LocalStorageService.carregarProdutos();

    lista.removeWhere((p) => p.id == id);

    await LocalStorageService.salvarProdutos(lista);
  }

  static Future<void> editarProduto(
      int id,
      String nome,
      double preco) async {

    List<Produto> lista =
    await LocalStorageService.carregarProdutos();

    for (int i = 0; i < lista.length; i++) {

      if (lista[i].id == id) {

        lista[i] = Produto(
          id: id,
          nome: nome,
          preco: preco,
          favorito: lista[i].favorito,
        );

        break;
      }
    }

    await LocalStorageService.salvarProdutos(lista);
  }

  static Future<void> favoritarProduto(int id) async {

    List<Produto> lista =
    await LocalStorageService.carregarProdutos();

    for (Produto p in lista) {

      if (p.id == id) {

        p.favorito = !p.favorito;
        break;
      }
    }

    await LocalStorageService.salvarProdutos(lista);
  }

  static Future<List<Produto>> listarProdutos() async {

    return await LocalStorageService.carregarProdutos();
  }
}