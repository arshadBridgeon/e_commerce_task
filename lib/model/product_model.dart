class ProductModel {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;    
  final String brand;
  final double rating;   
  final String image;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.brand,
    required this.rating,
    required this.image,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      price: (json['price'] as num).toDouble(),    
      brand: json['brand'] ?? '',
      rating: (json['rating'] as num).toDouble(),  
      image: json['thumbnail'] ?? '',
    );
  }
}
