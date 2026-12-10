class JewelryResponse {
  final List<Jewelry> jewelries;

  JewelryResponse({required this.jewelries});

  factory JewelryResponse.fromJson(Map<String, dynamic> json) {
    final items = json['jewelries'];

    if (items is! List) {
      throw FormatException('Catálogo no válido');
    }

    return JewelryResponse(
      jewelries: items
          .map((e) => Jewelry.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class Jewelry {
  final int id;
  final String name;
  final String category;
  final double price;
  final String image;
  final String description;

  Jewelry({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    required this.description,
  });

  factory Jewelry.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final price = json['price'];

    if (id is! int || price is! num || !price.isFinite || price < 0) {
      throw FormatException('Identificador o precio no válido');
    }

    return Jewelry(
      id: id,
      name: json['name'] as String? ?? 'Producto sin nombre',
      category: json['category'] as String? ?? 'Sin categoría',
      price: price.toDouble(),
      image: json['image'] as String? ?? '',
      description: json['description'] as String? ??
          'Descripción no disponible',
    );
  }
}