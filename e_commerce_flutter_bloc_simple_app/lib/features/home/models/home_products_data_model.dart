class ProductDataModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
   bool isAddedToCart;

  ProductDataModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.isAddedToCart = false,
  });

  
  ProductDataModel copyWith({bool? isAddedToCart}) {
    return ProductDataModel(
      id: id,
      name: name,
      description: description,
      price: price,
      imageUrl: imageUrl,
      isAddedToCart: isAddedToCart ?? this.isAddedToCart,
    );
  }
}
