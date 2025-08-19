import 'package:e_commerce_flutter_bloc_simple_app/features/home/home_bloc/home_bloc.dart';
import 'package:e_commerce_flutter_bloc_simple_app/features/home/models/home_products_data_model.dart';
import 'package:flutter/material.dart';

class ProductTileWidget extends StatelessWidget {
  final ProductDataModel productDataModel;
  final HomeBloc homeBloc;
  const ProductTileWidget({
    super.key,
    required this.productDataModel,
    required this.homeBloc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
            height: 200,
            width: double.infinity,
            child: Image.network(
              productDataModel.imageUrl,
              fit: BoxFit.cover,
              height: 200,
              width: double.infinity,
              loadingBuilder:
                  (
                    BuildContext context,
                    Widget child,
                    ImageChunkEvent? loadingProgress,
                  ) {
                    if (loadingProgress == null) {
                      return child; // Image fully loaded
                    }
                    return Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                  (loadingProgress.expectedTotalBytes ?? 1)
                            : null, // If total size unknown, use indeterminate spinner
                      ),
                    );
                  },
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.error,
                  size: 48,
                ); // Optional error handling
              },
            ),
          ),
          SizedBox(height: 12),
          Text(
            productDataModel.name,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Text(productDataModel.description, style: TextStyle(fontSize: 12)),
          SizedBox(height: 12),
          Text('\$${productDataModel.price.toString()}'),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: () {
                  homeBloc.add(
                    HomeProductWishListButtonClickedEvent(
                      clickedProduct: productDataModel,
                    ),
                  );
        
                },
                icon: Icon(Icons.favorite_border),
       
              ),
              IconButton(
                onPressed: () {
                  homeBloc.add(
                    HomeProductCartButtonClickedEvent(
                      clickedProduct: productDataModel,
                    ),
                  );
                },
                icon: Icon(productDataModel.isAddedToCart ? Icons.shopping_bag : Icons.shopping_bag_outlined, color: Colors.red,),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
