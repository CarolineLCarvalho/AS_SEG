
import 'package:flutter/material.dart';
import '../models/produto.dart';
import '../services/api_service.dart';
import 'detalhe_produto.dart';

class ListaProdutos extends StatefulWidget {
  const ListaProdutos({super.key});

  @override
  State<ListaProdutos> createState() => _ListaProdutosState();
}

class _ListaProdutosState extends State<ListaProdutos> {
  final ApiService apiService = ApiService();

  late Future<List<Produto>> futureProdutos;

  @override
  void initState() {
    super.initState();
    futureProdutos = apiService.buscarProdutos();
  }

  void atualizarProdutos() {
    setState(() {
      futureProdutos = apiService.buscarProdutos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ExploraAPI'),
        actions: [
          IconButton(
            onPressed: atualizarProdutos,
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Atualizar produtos',
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: FutureBuilder<List<Produto>>(
        future: futureProdutos,
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFFB99AD9),
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.cloud_off_rounded,
                    size: 65,
                    color: Color(0xFFB99AD9),
                  ),
                  const SizedBox(height: 16),
                  const Text('Ops! Algo deu errado.'),
                  const SizedBox(height: 8),
                  const Text('Não foi possível carregar os produtos.'),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: atualizarProdutos,
                    child: const Text('Tentar novamente'),
                  ),
                ],
              ),
            );
          }

          final produtos = snapshot.data ?? [];

          if (produtos.isEmpty) {
            return const Center(
              child: Text('Nenhum item encontrado'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: produtos.length + 1,

            itemBuilder: (context, index) {

              if (index == 0) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Descubra novos produtos',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF59476D),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Explore nosso catálogo e encontre seus favoritos.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF8E819C),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEDE4F7),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.auto_awesome_rounded,
                              color: Color(0xFF9274B8),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              '${produtos.length} produtos disponíveis',
                              style: const TextStyle(
                                color: Color(0xFF725A8E),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }

              final produto = produtos[index - 1];

              return Card(
                margin: const EdgeInsets.only(bottom: 14),
                elevation: 1,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetalheProduto(
                          produto: produto,
                        ),
                      ),
                    );
                  },

                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Container(
                          width: 95,
                          height: 95,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF2EDF8),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.network(
                              produto.thumbnail,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.image_not_supported_outlined,
                                  color: Color(0xFFB99AD9),
                                  size: 35,
                                );
                              },
                            ),
                          ),
                        ),

                        const SizedBox(width: 15),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                produto.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF59476D),
                                ),
                              ),

                              const SizedBox(height: 8),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEDE4F7),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  produto.category,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF80669E),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 9),

                              Text(
                                'R\$ ${produto.price.toStringAsFixed(2).replaceAll('.', ',')}',
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF9274B8),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 16,
                          color: Color(0xFFB99AD9),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
