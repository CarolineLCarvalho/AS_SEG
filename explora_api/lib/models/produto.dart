
class Produto {
  final int id;
  final String title;
  final String category;
  final double price;
  final double rating;
  final String thumbnail;

  Produto({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.rating,
    required this.thumbnail,
  });

  factory Produto.fromJson(Map<String, dynamic> json) {
    return Produto(
      id: json['id'],
      title: json['title'],
      category: json['category'],
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      thumbnail: json['thumbnail'],
    );
  }
}
