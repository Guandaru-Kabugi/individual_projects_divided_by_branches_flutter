//import 'package:e_commerce_flutter_bloc_simple_app/features/home/home_bloc/home_bloc.dart';
import 'package:e_commerce_flutter_bloc_simple_app/features/home/models/home_products_data_model.dart';
import 'package:e_commerce_flutter_bloc_simple_app/features/wishlist/wishlist_bloc/wishlist_bloc.dart';
import 'package:flutter/material.dart';

class WishlistTileWidget extends StatelessWidget {
  final ProductDataModel productDataModel;
  final WishlistBloc wishlistBloc;
  const WishlistTileWidget({super.key, required this.productDataModel, required this.wishlistBloc});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border:Border.all(color: Colors.black) ,
        borderRadius: BorderRadius.circular(12)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), 
            ),
            height: 200,
            width: double.infinity,
            child: Image.network(productDataModel.imageUrl,
            fit: BoxFit.cover,
            ),

          ),
          SizedBox(height: 12,),
          Text(productDataModel.name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
          SizedBox(height: 12,),
          Text(productDataModel.description, style: TextStyle(fontSize: 12),),
          SizedBox(height: 12,),
          Text('\$${productDataModel.price.toString()}'),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                    onPressed: () {
                      wishlistBloc.add(RemoveItemFromWishListEvent(productDataModel: productDataModel));
                    },
                    icon: Icon(Icons.favorite_border),
                  ),
                  
            ],
          ),
        ],
      ),
    );
  }
}