class ApiJewelry {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;

  const ApiJewelry({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
  });

  factory ApiJewelry.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final price = json['price'];

    if (id is! int || price is! num || !price.isFinite || price < 0) {
      throw const FormatException('Datos del producto no válidos');
    }

    return ApiJewelry(
      id: id,
      title: json['title'] as String? ?? 'Sin nombre',
      price: price.toDouble(),
      description: json['description'] as String? ?? 'Sin descripción',
      category: json['category'] as String? ?? 'Sin categoría',
      image: json['image'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'category': category,
      'image': image,
    };
  }
}
