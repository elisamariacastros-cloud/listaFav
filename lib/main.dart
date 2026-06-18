import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sp_persistencia/controle/listaProdutoController.dart';
import 'package:sp_persistencia/modelo/classes/produto.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController tecID = new TextEditingController();
  TextEditingController tecNome = new TextEditingController();
  TextEditingController tecPreco = new TextEditingController();

  late List<Produto> _produtos = [];

  /**
   * Inicializa  antes mesmo de desenhar a tela pela primeira vez
   */
  @override
  void initState() {
    super.initState();
    carregarDados();
  }

  /**
   * Função responsável por recarregar dados do list view
   */
  Future<void> carregarDados() async {
    try {
      final dados = await ListaProdutoController.listarProdutos();
      setState(() {
        _produtos = dados;
      });
    } catch (x) {
      print("Sem dados persistidos $x");
    }
  }

  /**
   * Chamada ao controlador para inserção de dados
   */
  void inserirDado() async {
    int id = int.parse(tecID.text);
    String nome = tecNome.text;
    double preco = double.parse(tecPreco.text);

    await ListaProdutoController.inserirProduto(id, nome, preco);
    print('Produto Inserido!');

    await carregarDados();
    limparCampos();
  }

  /**
   * Chamada ao controlador para deleção de dados
   */
  void deletarDado(int id) async {
    await ListaProdutoController.deletarProduto(id);
    await carregarDados();
  }
  void atualizarDado(
      int id,
      String nome,
      double preco) async {

    await ListaProdutoController.editarProduto(
      id,
      nome,
      preco,
    );

    await carregarDados();
  }

  /**
   * chamad a outra tela(view) para exibição detalhada de dados
   */
  // void preparaDelecao(Produto produto) {
  //   showDialog(
  //     context: context,
  //     builder: (context) => AlertDialog(
  //       title: Text("Deletar Dado"),
  //       content: Text('Tem certeza que deseja deletar o produto: ${produto.nome}?'),
  //       actions: [
  //         TextButton(
  //           onPressed: (){
  //             //função de chamada ao controlador para deleção do produto
  //             deletarDado(produto.id);
  //             Navigator.pop(context);
  //
  //             //feedback ao usuário de deleção
  //             ScaffoldMessenger.of(context).showSnackBar(
  //               SnackBar(
  //                 content: const Text('Produto deletado com sucesso!'),
  //                 backgroundColor: Colors.red,
  //                 behavior: SnackBarBehavior.floating, // Faz o snackbar flutuar (cantos arredondados)
  //                 duration: const Duration(seconds: 3), // Tempo em tela
  //                 action: SnackBarAction(
  //                   label: 'DESFAZER',
  //                   textColor: Colors.white,
  //                   onPressed: () {
  //                     // Código para desfazer a ação aqui
  //                     print('Ação desfeita!');
  //                   },
  //                 ),
  //               ),
  //             );
  //           },
  //           child: const Text('Deletar'),
  //         ),
  //         TextButton(
  //           onPressed: () => Navigator.pop(context),
  //           child: const Text('Cancelar'),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  /**
   * chamada à outra tela(view) para iniciar a edição visual do dado
   */
  void prepararEdicao(Produto produto) {

    TextEditingController idEdit =
    TextEditingController(
        text: produto.id.toString());

    TextEditingController nomeEdit =
    TextEditingController(
        text: produto.nome);

    TextEditingController precoEdit =
    TextEditingController(
        text: produto.preco.toString());

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Editar Produto"),
        content: SizedBox(
          height: 250,
          child: Column(
            children: [

              TextField(
                controller: idEdit,
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 10),

              TextField(
                controller: nomeEdit,
              ),

              const SizedBox(height: 10),

              TextField(
                controller: precoEdit,
                keyboardType:
                const TextInputType.numberWithOptions(
                    decimal: true),
              ),
            ],
          ),
        ),
        actions: [

          TextButton(
            onPressed: () async {

              atualizarDado(
                int.parse(idEdit.text),
                nomeEdit.text,
                double.parse(precoEdit.text),
              );

              Navigator.pop(context);
            },
            child: const Text("Atualizar"),
          ),

          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Cancelar"),
          ),
        ],
      ),
    );
  }

  /**
   * chamad a outra tela(view) para exibição detalhada de dados
   */
  void visualizarDado(Produto produto) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(produto.nome),
        content: Text('ID: ${produto.id}\nPreço: R\$ ${produto.preco.toStringAsFixed(2)}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  /**
   * Função auxiliar para a tela atual
   */
  void limparCampos() {
    setState(() {
      tecID.text = "";
      tecNome.text = "";
      tecPreco.text = "";
    });
  }

  /**
   * Função que constroe a tela atual
   */
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          children: [
            // Card de Cadastro
            Card(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    const Text("ID do produto"),
                    TextField(
                      controller: tecID,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    ),
                    const SizedBox(height: 12),
                    const Text("Nome do produto"),
                    TextField(controller: tecNome),
                    const SizedBox(height: 12),
                    const Text("Preço do produto"),
                    TextField(
                      controller: tecPreco,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
                    ),
                    const SizedBox(height: 12),
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: inserirDado,
                            child: const Text("Inserir"),
                          ),
                          const SizedBox(width: 10),
                          TextButton(
                            onPressed: limparCampos,
                            child: const Text("Limpar"),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Lista de Produtos Interativa
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: _produtos.isEmpty
                    ? const Center(child: Text('Nenhum produto cadastrado.'))
                    : ListView.builder(
                  itemCount: _produtos.length,
                  itemBuilder: (context, index) {
                    final produto = _produtos[index];


                    return Dismissible(
                      /**
                       * Evento dismissible para deleção jogando de lado
                       */
                      key: Key(produto.id.toString()),
                      direction: DismissDirection.startToEnd, // Permite arrastar apenas para a direita
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      confirmDismiss: (direction) async {
                        // Mostra um diálogo de confirmação na tela
                        return await showDialog<bool>(
                          context: context,
                          barrierDismissible: false, // Força o usuário a clicar em um dos botões
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text('Confirmar Exclusão'),
                              content: Text('Deseja mesmo deletar o produto "${produto.nome}"?'),
                              actions: <Widget>[
                                TextButton(
                                  onPressed: () => Navigator.of(context).pop(false), // Retorna false (cancela)
                                  child: const Text('Cancelar'),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.of(context).pop(true), // Retorna true (confirma)
                                  child: const Text('Deletar', style: TextStyle(color: Colors.red)),
                                ),
                              ],
                            );
                          },
                        );
                      },
                      onDismissed: (direction) {
                        deletarDado(produto.id);
                        // Feedback visual opcional usando o SnackBar que aprendemos!
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${produto.nome} foi removido.'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 2,
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          leading: const Icon(Icons.shopping_bag, color: Colors.blue),
                          title: Text(produto.nome),
                          subtitle: Text('R\$ ${produto.preco.toStringAsFixed(2)}'),
                          //evento do toque para visualização
                          onTap: () => visualizarDado(produto), // Toque rápido
                          //evento do click longo para edição
                          onLongPress: () => prepararEdicao(produto), // Toque longo
                          trailing: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              icon: Icon(
                                                Icons.favorite,
                                                color: produto.favorito
                                                    ? Colors.red
                                                    : Colors.grey,
                                              ),
                                              onPressed: () async {

                                                await ListaProdutoController
                                                    .favoritarProduto(produto.id);

                                                await carregarDados();
                                              },
                                              tooltip: 'Favorito',
                                            ),
                                          ],
                                        ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

