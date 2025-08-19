import 'package:e_commerce_flutter_bloc_simple_app/features/cart/ui/screens/cart_page.dart';
import 'package:e_commerce_flutter_bloc_simple_app/features/home/home_bloc/home_bloc.dart';
import 'package:e_commerce_flutter_bloc_simple_app/features/home/ui/widgets/product_tile_widget.dart';
import 'package:e_commerce_flutter_bloc_simple_app/features/wishlist/ui/screens/wishlist_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeState();
  }
}
//listen to the events and transform the states

class _HomeState extends State<Home> {

  void _showSnackBar(String message) {
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}

  @override
  void initState() {
    homeBloc.add(HomeInitialEvent());
    super.initState();
  }

  final HomeBloc homeBloc = HomeBloc();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      bloc: homeBloc,
      listenWhen: (previous, current) => current is HomeActionState,
      buildWhen: (previous, current) => current is! HomeActionState,
      listener: (context, state) {
        if (state is HomeNavigateToCartPage) {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (ctext) => CartPage()));
        } else if (state is HomeNavigateToWishListPage) {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (ctext) => WishlistPage()));
        }
        else if (state is HomeProductItemAddedToCartActionState) {
          _showSnackBar('Item added to cart');
        }
        else if (state is HomeProductItemAddedToWishListActionState) {
          _showSnackBar('Item Added to Wish List');
        }
        else if (state is HomeProductAlreadyInCartActionState) {
          _showSnackBar('Item already in the cart');
        }
        else if (state is HomeProductAlreadyInWishListActionState) {
          _showSnackBar('Item already in the wishList');
        }
      },
      builder: (context, state) {
        switch (state.runtimeType) {
          case HomeLoadingState:
            return Scaffold(body: Center(child: CircularProgressIndicator()));
          case HomeLoadedSuccessState:
            final successState = state as HomeLoadedSuccessState;
            return Scaffold(
              appBar: AppBar(
                backgroundColor: Theme.of(context).colorScheme.primary,
                actions: [
                  IconButton(
                    onPressed: () {
                      homeBloc.add(HomeWishListButtonNavigateEvent());
                    },
                    icon: Icon(Icons.favorite_border),
                  ),
                  IconButton(
                    onPressed: () {
                      homeBloc.add(HomeCartButtonNavigateEvent());
                    },
                    icon: Icon(Icons.shopping_bag_outlined),
                  ),
                ],

                title: Center(
                  child: Text(
                    'List of Items',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
              body: ListView.builder(
                itemCount: successState.products.length,
                itemBuilder: (context, index) {
                  return ProductTileWidget(
                    homeBloc: homeBloc,
                    productDataModel: successState.products[index],
                  );
                },
              ),
            );
          case HomeErrorState():
            return Scaffold(body: Text('An error occurred'));

          default:
            return SizedBox(height: 12);
        }
      },
    );

  }
}
