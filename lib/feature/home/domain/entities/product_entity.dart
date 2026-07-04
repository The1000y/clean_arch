class ProductEntity {
  final String id;
  final String name;
  final int price;
  final String description;
  final String category;
  final double rating;

  ProductEntity({
    required this.id,
    required this.name,
    required this.price,
    required this.description, required this.category, required this.rating,
  });

  @override
  String toString() {
    return 'ProductEntity{id: $id, name: $name, price: $price, description: $description, category: $category, rating: $rating }';
  }
}
