import 'package:e_commerce_flutter_bloc_simple_app/data/grocery_data.dart';
import 'package:e_commerce_flutter_bloc_simple_app/features/home/models/home_products_data_model.dart';

class ProductsMap {
  List<ProductDataModel> mapProducts() {
    return GroceryData.items.map((item) {
      return ProductDataModel(
        id: item['id'],
        name: item['name'],
        description: item['description'],
        price: item['price'],
        imageUrl: item['imageUrl'],
      );
    }).toList();
  }
}
