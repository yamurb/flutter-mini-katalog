class Product {
  final int id;
  final String name;
  final String tagline;
  final double price;
  final String image;
  final String category;
  final String description;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.price,
    required this.image,
    required this.category,
    required this.description,
    required this.specs,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final rawSpecs = (json['specs'] as Map<String, dynamic>? ?? {});
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      tagline: json['tagline'] as String,
      price: (json['price'] as num).toDouble(),
      image: json['image'] as String,
      category: json['category'] as String? ?? 'General',
      description: json['description'] as String,
      specs: rawSpecs.map((key, value) => MapEntry(key, value.toString())),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'tagline': tagline,
      'price': price,
      'image': image,
      'category': category,
      'description': description,
      'specs': specs,
    };
  }

  String get formattedPrice {
    final whole = price.toInt();
    final text = whole.toString();
    if (text.length > 3) {
      return '\$${text.substring(0, text.length - 3)},${text.substring(text.length - 3)}';
    }
    return '\$$whole';
  }
}
