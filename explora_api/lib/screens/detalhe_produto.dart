
import 'package:flutter/material.dart';
import '../models/produto.dart';

class DetalheProduto extends StatelessWidget {
  final Produto produto;

  const DetalheProduto({
    super.key,
    required this.produto,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes do produto'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Imagem do produto
            Container(
              width: double.infinity,
              height: 280,
              decoration: BoxDecoration(
                color: const Color(0xFFEDE4F7),
                borderRadius: BorderRadius.circular(25),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Image.network(
                  produto.thumbnail,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.image_not_supported_outlined,
                      size: 70,
                      color: Color(0xFFB99AD9),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Categoria
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 7,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFEDE4F7),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                produto.category,
                style: const TextStyle(
                  color: Color(0xFF80669E),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Nome
            Text(
              produto.title,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF59476D),
              ),
            ),

            const SizedBox(height: 12),

            // Preço
            Text(
              'R\$ ${produto.price.toStringAsFixed(2).replaceAll('.', ',')}',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF9274B8),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Informações do produto',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF59476D),
              ),
            ),

            const SizedBox(height: 15),

            // Informações
            _informacao(
              Icons.tag_rounded,
              'Identificação',
              'ID: ${produto.id}',
            ),

            _informacao(
              Icons.category_outlined,
              'Categoria',
              produto.category,
            ),

            _informacao(
              Icons.attach_money_rounded,
              'Preço',
              'R\$ ${produto.price.toStringAsFixed(2).replaceAll('.', ',')}',
            ),

            _informacao(
              Icons.star_rounded,
              'Avaliação',
              '${produto.rating} / 5',
            ),
          ],
        ),
      ),
    );
  }

  Widget _informacao(IconData icone, String titulo, String valor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(
            icone,
            color: const Color(0xFFB99AD9),
            size: 25,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF9B8DA8),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  valor,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF59476D),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
