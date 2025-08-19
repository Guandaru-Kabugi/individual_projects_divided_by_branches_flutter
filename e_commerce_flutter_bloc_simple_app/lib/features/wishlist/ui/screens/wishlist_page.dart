import 'package:e_commerce_flutter_bloc_simple_app/features/wishlist/ui/widgets/wishlist_tile_widget.dart';
import 'package:e_commerce_flutter_bloc_simple_app/features/wishlist/wishlist_bloc/wishlist_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishlistPage extends StatefulWidget{
  const WishlistPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _WishListPageState();
  }
}
class _WishListPageState extends State<WishlistPage>{

  @override
  void initState() {
    wishlistBloc.add(WishListInitialEvent());
    super.initState();
  }
  final WishlistBloc wishlistBloc = WishlistBloc();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Center(child: Text('Wish List Page', style: TextStyle(color: Colors.white),),),
      ),
      body: BlocConsumer(
        bloc: wishlistBloc,
        buildWhen: (previous, current) {
          return current is !WishListActionState;
        },
        listenWhen: (previous, current) {
          return current is WishListActionState;
        },
        builder:(context, state) {
          switch (state.runtimeType) {
            case WishListLoadedSuccessState:
            final successState = state as WishListLoadedSuccessState;
              return ListView.builder(
                itemCount: successState.wishListItems.length,
                itemBuilder: (context, index) {
                  return WishlistTileWidget(
                    wishlistBloc: wishlistBloc,
                    productDataModel: successState.wishListItems[index],
                  );
                },
              );
            default:
            return Text('An error occurred');
          }          
        }, 
        listener:(context, state) {
          if (state is RemoveItemFromWishListState) {
            ScaffoldMessenger.of(context).clearSnackBars();
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Item removed from Wish List')));
          }
        },),
    );
  }
}
