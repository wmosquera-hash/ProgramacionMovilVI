class JewelryResponse {
  final List<Jewelry> jewelries;
  JewelryResponse({required this.jewelries});
  factory JewelryResponse.fromJson(Map<String, dynamic> json) {
    return JewelryResponse(
      jewelries: (json['jewelries'] as List).map((e) => Jewelry.fromJson(e)).toList(),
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
  Jewelry({required this.id, required this.name, required this.category, required this.price, required this.image, required this.description});
  factory Jewelry.fromJson(Map<String, dynamic> json) {
    return Jewelry(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      price: (json['price'] as num).toDouble(),
      image: json['image'],
      description: json['description'],
    );
  }
}