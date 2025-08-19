import 'package:e_commerce_flutter_bloc_simple_app/features/cart/cart_bloc/cart_bloc.dart';
import 'package:e_commerce_flutter_bloc_simple_app/features/cart/ui/widgets/cart_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CartPageState();
  }
}

class _CartPageState extends State<CartPage> {
  @override
  void initState() {
    cartBloc.add(CartInitialEvent());
    super.initState();
  }

  final CartBloc cartBloc = CartBloc();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Center(
          child: Text('Cart Page', style: TextStyle(color: Colors.white)),
        ),
      ),
      body: BlocConsumer<CartBloc, CartState>(
        bloc: cartBloc,
        listenWhen: (previous, current) => current is CartActionState,
        buildWhen: (previous, current) => current is! CartActionState,
        listener: (context, state) {
          if (state is CartItemRemovedActionState) {
            ScaffoldMessenger.of(context).clearSnackBars();
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Item removed from cart')));
          }
        },
        builder: (context, state) {
          switch (state.runtimeType) {
            case CartLoadingState:
              return Center(child: CircularProgressIndicator());
            case CartLoadedSuccessState:
              final cartSuccessState = state as CartLoadedSuccessState;
              return ListView.builder(
                itemCount: cartSuccessState.cartItems.length,
                itemBuilder: (context, index) {
                  return CartTileWidget(
                    cartBloc: cartBloc,
                    productDataModel: cartSuccessState.cartItems[index],
                  );
                },
              );
            default:
              return Center(
                child: Text('Something went wrong or cart is empty.'),
              );
          }
        },
      ),
    );
  }
}
