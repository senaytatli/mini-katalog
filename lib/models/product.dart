class Product {
  const Product({required this.id, required this.name, required this.category, required this.price, required this.image, required this.description});
  final int id;
  final String name, category, image, description;
  final double price;
  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'] as int, name: json['name'] as String,
    category: json['category'] as String, price: (json['price'] as num).toDouble(),
    image: json['image'] as String, description: json['description'] as String);
  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'category': category, 'price': price, 'image': image, 'description': description};
}
String priceText(double price) => '${price.toStringAsFixed(2).replaceAll('.', ',')} ₺';
