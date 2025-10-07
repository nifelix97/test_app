class Product {
  final int id;
  final String name;
  final double price;
  final String description;
  final String image;
  final String category;
  final double rating;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.image,
    required this.category,
    this.rating = 0.0,
    this.stock = 0,
  });

  // Convert Product to Map (for JSON serialization)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'description': description,
      'image': image,
      'category': category,
      'rating': rating,
      'stock': stock,
    };
  }

  // Create Product from Map (for JSON deserialization)
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      price: map['price'].toDouble(),
      image: map['image'],
      category: map['category'],
      rating: map['rating']?.toDouble() ?? 0.0,
      stock: map['stock'] ?? 0,
    );
  }
}

// Sample product data
List<Product> sampleProducts = [
  Product(
    id: 1,
    name: "Milkshake",
    price: 999.99,
    description: "A delicious milkshake made with fresh ingredients.",
    image: "assets/images/mlk.png",
    category: "soft drinks",
    rating: 4.8,
    stock: 50,
  ),
  Product(
    id: 2,
    name: "Samsung Galaxy S24",
    price: 799.99,
    description: "milkshake made with fresh ingredients. it's very tasty and refreshing. it's made with fresh ingredients.",
    image: "assets/images/a5z9uyuwn.png",
    category: "soft drinks",
    rating: 4.6,
    stock: 35,
  ),
  Product(
    id: 3,
    name: "Ice Cream",
    price: 1199.99,
    description: "Creamy and delicious ice cream made with real fruit and natural ingredients.",
    image: "assets/images/icecream.png",
    category: "soft drinks",
    rating: 4.9,
    stock: 25,
  ),
  Product(
    id: 4,
    name: "Coca Cola",
    price: 349.99,
    description: "Refreshing Coca Cola beverage with a classic taste. Perfect for any occasion and served chilled.",
    image: "assets/images/coca.png",
    category: "beverages",
    rating: 4.7,
    stock: 60,
  ),

  Product(
    id: 5,
    name: "yogurt",
    price: 79.99,
    description: "Creamy and delicious yogurt made with real fruit and natural ingredients.",
    image: "assets/images/yogurt.png",
    category: "dairy",
    rating: 4.4,
    stock: 100,
  ),
  Product(
    id: 6,
    name: "juice",
    price: 129.99,
    description: "Refreshing juice made from a blend of real fruits. Packed with vitamins and perfect for a quick boost.",
    image: "assets/images/juice.png",
    category: "Beverages",
    rating: 4.5,
    stock: 75,
  ),
  Product(
    id: 7,
    name: "straw juice",
    price: 199.99,
    description: "Refreshing straw juice made from a blend of real fruits. Packed with vitamins and perfect for a quick boost.",
    image: "assets/images/staw.png",
    category: "Beverages",
    rating: 4.6,
    stock: 40,
  ),
];

List<Product> getProductsByCategory(String category) {
  return sampleProducts.where((product) => product.category == category).toList();
}

List<Product> searchProducts(String query) {
  return sampleProducts.where((product) =>
      product.name.toLowerCase().contains(query.toLowerCase()) ||
      product.description.toLowerCase().contains(query.toLowerCase()) ||
      product.category.toLowerCase().contains(query.toLowerCase())
  ).toList();
}

List<Product> getTopRatedProducts() {
  var sortedProducts = List<Product>.from(sampleProducts);
  sortedProducts.sort((a, b) => b.rating.compareTo(a.rating));
  return sortedProducts.take(10).toList();
}

List<Product> getFeaturedProducts() {
  // Return products with high rating and good stock
  return sampleProducts.where((product) => 
      product.rating >= 4.5 && product.stock > 20
  ).toList();
}

List<String> getCategories() {
  return sampleProducts.map((product) => product.category).toSet().toList();
}

Product? getProductById(int id) {
  try {
    return sampleProducts.firstWhere((product) => product.id == id);
  } catch (e) {
    return null;
  }
}
